From: "ISibboI" <ISibboI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Immich external libraries permission error
Date: Wed, 25 Sep 2024 05:51:05 +0000
Message-ID: <344354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344354
X-GitHub-Login: ISibboI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When trying to set up external libraries with immich via the web interface, I always get `Error: EACCES: permission denied, stat /home/syncthing/Pictures`. It does work though for a newly created directory `/immich-test` as described below.

### Steps To Reproduce

I set up immich like this in my [/etc/nixos/configuration.nix](https://github.com/ISibboI/nixos-server-setup/blob/23fd576202d00d082912a86115362a41f0964bc7/configuration.nix#L346-L352):

```
  # Immich
  services.immich = {
    enable = true;
  };

  # Allow immich to access syncthing temporarily
  systemd.services.immich-server.serviceConfig.ReadWritePaths = ["/home/syncthing"];
```

And then I checked the permissions:
```
drwxr-xr-x   1 root root   40 Nov  6  2023 home
drwxr-xr-x 1 syncthing syncthing  64 Sep 24 18:17 syncthing
drwxr-xr-x 1 syncthing syncthing 1628 Mar 26  2024 Pictures
```

### Expected behavior

Immich should be able to read the directory.

### Futher info

I tried the same with `/home/immich`, and it also gives EACCES. 

But when I try it with a newly created directory `/immich-test` with the following permissions, it just works.

 ```
drwxr-xr-x   1 root root    0 Sep 25 08:48 immich-test
```

### Notify maintainers

@jvanbruegge @oddlama 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.11 (Vicuna), 24.11.git.965289e5e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.7`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344354
