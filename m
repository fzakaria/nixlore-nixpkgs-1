From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: It would be nice if `hashedPasswordFile` could be set to a path
Date: Sun, 15 Sep 2024 13:13:46 +0000
Message-ID: <342064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342064
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

At the moment, [`users.users.<name>.hashedPasswordFile` has to be set to either `null` or a `string`](https://github.com/NixOS/nixpkgs/blob/2505777e0c90e4ae553b40033dfd931aaa442ea5/nixos/modules/config/users-groups.nix#L299-L300):
```nix
      hashedPasswordFile = mkOption {
        type = with types; nullOr str;
```
As a result, I end up doing this in my config:
```nix
{
  users.users.root.hashedPasswordFile = builtins.toString pathToFile;
}
```
It would be nice if I didn’t have to do `builtins.toString` here. It’s kind of weird that you have to represent this particular path as a string because the Nix expression language already has a data type specifically for paths.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.9, NixOS, 24.05 (Uakari), 24.05.4847.44a71ff39c18`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342064
