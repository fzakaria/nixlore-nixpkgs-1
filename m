From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `systemd --user enable` links to `/nix/store/**` directly rather than to `/etc/systemd/user/*`
Date: Wed, 25 Sep 2024 07:17:45 +0000
Message-ID: <344371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344371
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I run `systemctl --user enable foo.service`, a symlink is created at `~/.config/systemd/user/foo.service` pointing to `/nix/store/*-unit-foo.service/foo.service`. However, if the service is updated with a `nixos-rebuild` command, that `/nix/store` path would be pointing to an old version of the service file. Therefore, a better link target should be `/etc/systemd/user/*`, which is updated after running `nixos-rebuild`.

### Steps To Reproduce
Add the following in `configuration.nix`:
```nix
systemd.user.services.foo = {
  script = "echo 'version 1'";
  wantedBy = [ "default.target" ];
};
```
Then run
```sh
sudo nixos-rebuild switch
systemctl --user enable foo.service
grep version $(grep -oP '(?<=^ExecStart=).*' ~/.config/systemd/user/foo.service)
```
This will output `echo 'version 1'`. Now, change the `echo 'version 1'` in `configuration.nix` to `echo 'version 2'`, and run
```sh
sudo nixos-rebuild switch
grep version $(grep -oP '(?<=^ExecStart=).*' ~/.config/systemd/user/foo.service)
```
This will still output `echo 'version 1'` while the expected result is `echo 'version 2'`. If we run
```sh
grep version $(grep -oP '(?<=^ExecStart=).*' /etc/systemd/user/foo.service)
```
instead, then the result will be `echo 'version 2'`, which is expected.

### Expected behavior
Already explained above.

### Screenshots

### Additional context

### Notify maintainers

@flokli @kloenk

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.111, NixOS, 24.05 (Uakari), 24.05.5218.23cbb250f3bf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344371
