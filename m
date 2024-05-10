From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix build in macOS sandbox
Date: Fri, 10 May 2024 08:37:20 +0000
Message-ID: <308830.c2104191920@nixpkgs.nixlore.dev>
In-Reply-To: <308830@nixpkgs.nixlore.dev>
References: <308830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308830#issuecomment-2104191920
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s weird. Just checking, did you restart Nix daemon after setting `sandbox = true` in nix.conf (if that wasn’t there before)?

Perhaps I’m on some weird Nixpkgs revision? I’ll try re-building with the commit you’ve used, but that’ll take some time.

flake.nix
```nix
{
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";

    # Fix for https://github.com/NixOS/nixpkgs/issues/303193.
    nixpkgs-staging.url = "nixpkgs/staging";
    nixpkgs-staging.flake = false;
  };

  outputs = inputs:
    let
      inherit (inputs.nixpkgs) lib;

      # See https://github.com/NixOS/nixpkgs/issues/303193
      # Nixpkgs from flake.lock does not have this fix yet.
      fixNixpkgsIssue303193 = _: prev:
        let
          patchPath = "/pkgs/development/libraries/glibc/2.39-master.patch";
          overridePatch = p: p.overrideAttrs (oldAttrs: {
            patches = lib.remove (prev.path + patchPath) oldAttrs.patches ++ [
              (inputs.nixpkgs-staging + patchPath)
            ];
          });
        in
        lib.genAttrs [ "glibc" "glibcCross" ] (attr: overridePatch prev.${attr});

      fixNixpkgsIssue308830 = _: prev: {
        systemd = prev.systemd.overrideAttrs (oldAttrs: {
          mesonFlags = oldAttrs.mesonFlags ++ [
            (lib.mesonOption "split-bin" "false")
          ];
        });
      };

      pkgs = import inputs.nixpkgs {
        localSystem.system = "aarch64-darwin";
        crossSystem.config = "x86_64-unknown-linux-gnu";
        overlays = [
          fixNixpkgsIssue303193
          #fixNixpkgsIssue308830
        ];
      };
    in
    {
      packages.aarch64-darwin.systemdLibs = pkgs.systemdLibs;
    };
}
```
flake.lock
```json
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1714076141,
        "narHash": "sha256-Drmja/f5MRHZCskS6mvzFqxEaZMeciScCTFxWVLqWEY=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "7bb2ccd8cdc44c91edba16c48d2c8f331fb3d856",
        "type": "github"
      },
      "original": {
        "id": "nixpkgs",
        "ref": "nixos-unstable",
        "type": "indirect"
      }
    },
    "nixpkgs-staging": {
      "locked": {
        "lastModified": 1714720034,
        "narHash": "sha256-VOovqY2SLJQfT0TORoBUZB6LZpNkpB9yn9VESTQcKjs=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "1095a7db7590b98959980bccab0dbf1d44dbcd08",
        "type": "github"
      },
      "original": {
        "id": "nixpkgs",
        "ref": "staging",
        "type": "indirect"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs",
        "nixpkgs-staging": "nixpkgs-staging"
      }
    }
  },
  "root": "root",
  "version": 7
}
```
```
% sudo launchctl kickstart -k system/org.nixos.nix-daemon
% nix --version                                          
nix (Nix) 2.18.1
% nix show-config sandbox                                
true
% nix build --rebuild .#systemdLibs                      
warning: Git tree '/Users/admin/dmatools' is dirty
error: builder for '/nix/store/rfg0fbrgqhyp42lcsy0bznv5mng61hic-systemd-minimal-libs-x86_64-unknown-linux-gnu-255.4.drv' failed with exit code 1;
       last 10 log lines:
       >                    ^^^^^^^^^^^^
       >   File "/nix/store/kqsqlfvvr4gr3q83vl43gprk47rbsc5d-python3-3.11.9/lib/python3.11/pathlib.py", line 1163, in lstat
       >     return self.stat(follow_symlinks=False)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/kqsqlfvvr4gr3q83vl43gprk47rbsc5d-python3-3.11.9/lib/python3.11/pathlib.py", line 1013, in stat
       >     return os.stat(self, follow_symlinks=follow_symlinks)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > PermissionError: [Errno 1] Operation not permitted: '/usr/sbin'
       >
       > ERROR: Unhandled python OSError. This is probably not a Meson bug, but an issue with your build environment.
       For full logs, run 'nix log /nix/store/rfg0fbrgqhyp42lcsy0bznv5mng61hic-systemd-minimal-libs-x86_64-unknown-linux-gnu-255.4.drv'.
```
