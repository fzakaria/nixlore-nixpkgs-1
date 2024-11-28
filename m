From: "lifeashansen" <lifeashansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_ags_gnome.gnome-bluetooth_=E2=86=92_pkgs.gnome-?= =?utf-8?q?bluetooth?=
Date: Thu, 28 Nov 2024 14:20:24 +0000
Message-ID: <359856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359856
X-GitHub-Login: lifeashansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Package Information

https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/by-name/ag/ags/package.nix#L70

Change gnome.gnome-bluetooth to pkgs.gnome-bluetooth in ags package.nix . It used to be a warning but now its completely an error after updating my flake and I cant rebuild.

This is the error am getting
```
home-manager switch -b backup --flake .#asherah
warning: Git tree '/home/asherah/nix' is dirty
warning: updating lock file '/home/asherah/nix/flake.lock':
• Updated input 'ags/nixpkgs':
    'github:NixOS/nixpkgs/0e74ca98a74bc7270d28838369593635a5db3260?narHash=sha256-g1v0TsWBQPX97ziznfJdWhgMyMGtoBFs102xSYO4syU%3D' (2024-02-21)
  → follows 'nixpkgs'
warning: Git tree '/home/asherah/nix' is dirty
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'home-manager-generation'
         whose name attribute is located at /nix/store/bpva9vqzsfajvjph5vmj4zpszmja1ikb-source/pkgs/stdenv/generic/make-derivation.nix:333:7

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'
         at /nix/store/bpva9vqzsfajvjph5vmj4zpszmja1ikb-source/pkgs/build-support/trivial-builders/default.nix:68:17:
           67|         enableParallelBuilding = true;
           68|         inherit buildCommand name;
             |                 ^
           69|         passAsFile = [ "buildCommand" ]

       … while evaluating the option `home.activation.installPackages.data':

       … while evaluating definitions from `/nix/store/q1ss75nhmjiydyqw8lbzwbx7cqk8z0qq-source/modules/home-environment.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The ‘gnome.gnome-bluetooth’ was moved to top-level. Please use ‘pkgs.gnome-bluetooth’ directly.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359856
