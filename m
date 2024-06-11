From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Multiple libXNVCtrl in system after update
Date: Tue, 11 Jun 2024 23:47:42 +0000
Message-ID: <319167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319167
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Greetings.

I'm currently using the Nvidia beta 555.52.04 driver.
After an update, NixOS replaced `libXNVCtrl-555.52.04` with `libXNVCtrl-390.157` and `libXNVCtrl-550.90.07`. According to [this pull request](https://github.com/NixOS/nixpkgs/pull/318092), this library is not tied to the driver version. However, now I have two versions of the library in my system, whereas before I had only `libXNVCtrl-555.52.04`, which matched my Nvidia driver version.

I would prefer to have only one version of the library, ideally matching the Nvidia driver version, to avoid any unexpected behavior. Is there something I should do on my end to achieve this?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Be nvidia user.
2. Update nix flake and rebuild.
3. two `libXNVCtrl` appear.

### Expected behavior
Having one `libXNVCtrl` in system and matched with nvidia driver version if possible.

### Screenshots
![изображение](https://github.com/NixOS/nixpkgs/assets/132572320/d2c4c4bb-d477-4901-953c-766a4848f25f)

### Additional context
Add any other context about the problem here.

### Notify maintainers

@aidalgol @kira-bruneau  @Kiskae
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3-xanmod1, NixOS, 24.11 (Vicuña), 24.11.20240609.c7b821b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix Super) 2.22.0pre20240422_5ecd820`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/rljkm6h18fjvavm6l17jiil8glphc44f-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319167
