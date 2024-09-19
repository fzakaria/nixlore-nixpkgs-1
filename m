From: "0x42697262" <0x42697262@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vmware-modules
Date: Thu, 19 Sep 2024 14:43:26 +0000
Message-ID: <339507.c2361205795@nixpkgs.nixlore.dev>
In-Reply-To: <339507@nixpkgs.nixlore.dev>
References: <339507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339507#issuecomment-2361205795
X-GitHub-Login: 0x42697262
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You'll need to extend the `linuxPackages` attribute set by using `extend()`. So it should look like this:
> 
> ```nix
> nixpkgs.overlays = [
>   (
>     final: prev: {
>       linuxPackages = prev.linuxPackages.extend (
>         _lpfinal: _lpprev: {
>           vmware = prev.linuxPackages.vmware.overrideAttrs (_oldAttrs: {
>             version = "workstation-17.5.2-k6.9+-unstable-2024-08-22";
>             src = final.fetchFromGitHub {
>               owner = "nan0desu";
>               repo = "vmware-host-modules";
>               rev = "b489870663afa6bb60277a42a6390c032c63d0fa";
>               hash = "sha256-9t4a4rnaPA4p/SccmOwsL0GsH2gTWlvFkvkRoZX4DJE=";
>             };
>           });
>         }
>       );
>     }
>   )
> ];
> ```
> 
> Also, if you have set your kernel like in the following code block anywhere, use whatever you used (in the code block below `linuxPackages_latest`) instead of `linuxPackages`.
> 
> ```nix
> kernelPackages = pkgs.linuxPackages_latest;
> ```

Ah, apologies. I haven't updated my comment but I have did that same thing (sort of):

```nix
  nixpkgs.overlays = [
    (final: prev: {
      linuxPackages_latest = prev.linuxPackages_latest.extend (lpself: lpsuper: {
        vmware = prev.linuxPackages.vmware.overrideAttrs (old: {
          src = prev.fetchFromGitHub {
            owner = "nan0desu";
            repo = "vmware-host-modules ";
            rev = "b489870663afa6bb60277a42a6390c032c63d0fa";
            sha256 = "242192cf2e47c499225f716e5e50b2a90b26a86a3f055c08d0cd5fe66dba254f";
          };
          version = "workstation-17.5.2-k6.9+";
        });
      });
    })
  ];
  virtualisation.vmware.host = {
    enable = true;
  };
```

However, I get error related either of the two:

```
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
error: builder for '/nix/store/7k08x8xi74kw9zqb7i2q61j4q51d4rks-source.drv' failed with exit code 
       last 10 log lines:
       > trying https://github.com/nan0desu/vmware-host-modules
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       > 100  283k    0  283k    0     0  27388      0 --:--:--  0:00:10 --:--:-- 67032
       > unpacking source archive /build/b489870663afa6bb60277a42a6390c032c63d0fa.tar.gz
       >
       > gzip: stdin: not in gzip format
       > tar: Child returned status 1
       > tar: Error is not recoverable: exiting now
       > do not know how to unpack source archive /build/b489870663afa6bb60277a42a6390c032c63d0fa.
       For full logs, run 'nix log /nix/store/7k08x8xi74kw9zqb7i2q61j4q51d4rks-source.drv'.
[1/1/11 built (1 failed), 1/0/2 copied (41.4/501.2 MiB), 35.3/202.3 MiB DL] building source: do n
error: 1 dependencies of derivation '/nix/store/h71c7hxzs9pfyhw86k9kx4l15dsx62l7-vmware-modules-tm
p-workstation-17.5.2-k6.9-sharishth.drv' failed to build
error: 1 dependencies of derivation '/nix/store/22rmmbc0pakzdvbqfpgsqj70j3n069ln-linux-6.10.10-mod
ules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fy2h5l0l2vq4ay182cljv8hn69c6f51w-nixos-system-Atom
icBird-24.11.20240913.345c263.drv' failed to build
```
or

```
error: builder for '/nix/store/wasachbh0c9m28p9q0vh2qb5b4mdfmqi-linux-6.10.10-modules.drv' failed 
with exit code 1;
       last 3 log lines:
       > created 29 symlinks in user environment
       > inconsistent kernel versions: 6.10.10
       > 6.6.51
       For full logs, run 'nix log /nix/store/wasachbh0c9m28p9q0vh2qb5b4mdfmqi-linux-6.10.10-modul
es.drv'.
error: 1 dependencies of derivation '/nix/store/j08jcnkw7w8wkd565sgmwj24vs3inw4s-nixos-system-Atom
icBird-24.11.20240913.345c263.drv' failed to build
```


I have another approach which works but it does the same error above (2nd one):

```nix
  nixpkgs.overlays = [
    (final: prev: {
      linuxPackages_latest = prev.linuxPackages_latest.extend (lpself: lpsuper: {
        vmware = prev.linuxPackages.vmware.overrideAttrs (old: {
          patches = (old.patches or [ ]) ++ [
            (prev.fetchpatch {
              url = "https://github.com/nan0desu/vmware-host-modules/commit/d9f51eee7513715830ac214f1b25db79059f5270.patch";
              hash = "sha256-9NfbJX4QztuvkeKZYvlB8kdvls3dTlzpBc0ftj/9ZZE=";
            })
            # ./patches/vmware.patch
          ];
          version = "workstation-17.5.2-k6.9+";
        });
      });
    })
  ];
```
