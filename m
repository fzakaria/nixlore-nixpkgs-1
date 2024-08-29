From: "Andy3153" <Andy3153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mpv-notify-send
Date: Thu, 29 Aug 2024 12:29:45 +0000
Message-ID: <338170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338170
X-GitHub-Login: Andy3153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1.
```nix
nixpkgs.overlays =
[
  (final: prev:
  {
    mpv = prev.mpv.override
    {
      scripts = [ final.mpvScripts.mpv-notify-send ];
    };
  })
];

environment.systemPackages = [ pkgs.mpv ];
```
OR
```nix
home-manager.users.<userName>.programs.mpv =
{
  enable = true;
  package =
  (pkgs.mpv-unwrapped.wrapper
  {
    scripts = [ pkgs.mpvScripts.mpv-notify-send ];
    mpv = pkgs.mpv-unwrapped.override { };
  });
};
```
2. Rebuild
### [Build log](https://pastebin.com/3i6bGSdY)

### Additional context

I'll be honest, I am not sure if this is catalogued as a build failure or not, because if I add `mpvScripts.mpv-notify-send` to `environment.systemPackages`, without modifying the wrapper of mpv or creating an overlay for it, the configuration builds. So, adding it as a script is at fault, not the derivation itself

### Notify maintainers
@r3n3gad3p3arl

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.5-zen1, NixOS, 24.11 (Vicuna), 24.11.20240828.71e91c4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338170
