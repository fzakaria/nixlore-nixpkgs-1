From: "stupidcomputer" <stupidcomputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/users: users.users.root.isNormalUser = true; causes weird eval problem
Date: Sun, 13 Jul 2025 04:34:37 +0000
Message-ID: <424404.c3066590213@nixpkgs.nixlore.dev>
In-Reply-To: <424404@nixpkgs.nixlore.dev>
References: <424404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424404#issuecomment-3066590213
X-GitHub-Login: stupidcomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have figured out why this is the case, but I'm not sure what the fix is exactly. The option is defined in two places:

1. [line 475 @ users-groups.nix](https://github.com/NixOS/nixpkgs/blob/10e687235226880ed5e9f33f1ffa71fe60f2638a/nixos/modules/config/users-groups.nix#L475) (case 1):

```nix
[...]
      config = mkMerge [
        {
          name = mkDefault name;
          shell = mkIf config.useDefaultShell (mkDefault cfg.defaultUserShell);
        }
        (mkIf config.isNormalUser {
          group = mkDefault "users";
          createHome = mkDefault true;
          home = mkDefault "${cfg.defaultUserHome}/${config.name}";
          homeMode = mkDefault "700";
          useDefaultShell = mkDefault true;
          isSystemUser = mkDefault false;
[...]
```

2. [line 839 @ users-groups.nix](https://github.com/NixOS/nixpkgs/blob/10e687235226880ed5e9f33f1ffa71fe60f2638a/nixos/modules/config/users-groups.nix#L839) (case 2):

```nix
[...]
      users.users = {
        root = {
          uid = ids.uids.root;
          description = "System administrator";
          home = "/root";
          shell = mkDefault cfg.defaultUserShell;
          group = "root";
        };
        nobody = {
          uid = ids.uids.nobody;
          isSystemUser = true;
          description = "Unprivileged account (don't use!)";
          group = "nogroup";
        };
      };
[...]
```

In case 2, the root user shell is supplied, but in case 1, the shell is only set if the user `isNormalUser`, which should never be the case for root. My patch is hacky, and so I won't submit it yet. It involves changing one of the `lib.mkDefault` instances to `lib.mkOptionDefault` instances, which reduces the priority of one of the options so that execution can fall though to the [assertions construction starting at line 1039](https://github.com/NixOS/nixpkgs/blob/10e687235226880ed5e9f33f1ffa71fe60f2638a/nixos/modules/config/users-groups.nix#L1039). A trivial assertion can be inserted, like so:
```nix
          {
            assertion = !cfg.users.root.isNormalUser;
            message =
              ''
              root cannot be a normal user!

              Hint: don't set users.users.root.isNormalUser = true
              '';
          }

```
The problem is that this solution engages in abuse of `lib.mkOptionDefault` -- and I'm not entirely certain how it should be used in this case. I'm more than happy to prepare a PR if someone wants to chime in regarding this. If anyone would like to see my stupid diff that I prepared, [here it is](https://github.com/stupidcomputer/nixpkgs/commit/db37f1c6812edacbdec1a977664719d81a71d297.diff).
