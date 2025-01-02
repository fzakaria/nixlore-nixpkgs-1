From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chntpw: patch to build with gcc14
Date: Thu, 02 Jan 2025 21:18:56 +0000
Message-ID: <370154.rc1901267745@nixpkgs.nixlore.dev>
In-Reply-To: <370154.rc1901267175@nixpkgs.nixlore.dev>
References: <370154@nixpkgs.nixlore.dev> <370154.rc1901267175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370154#discussion_r1901267745
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chntpw/package.nix b/pkgs/by-name/ch/chntpw/package.nix
> @@ -58,6 +58,10 @@ stdenv.mkDerivation rec {
>        url = "https://sources.debian.org/data/main/c/chntpw/140201-1/debian/patches/14_improve_description";
>        sha256 = "11y5kc4dh4zv24nkb0jw2zwlifx6nzsd4jbizn63l6dbpqgb25rs";
>      })
> +    (fetchpatch {
> +      url = "https://git.launchpad.net/ubuntu/+source/chntpw/plain/debian/patches/17_hexdump-pointer-type.patch";
> +      sha256 = "1jss370f1anhzfvq9753j1h38qvxvp13ds0q379f78ijh8sr6xj0";

```
HEAD is now at 8cfe251b13b6 libpoly: remove -Werror; fix clang-19 (#368397)
Previous HEAD position was 8cfe251b13b6 libpoly: remove -Werror; fix clang-19 (#368397)
HEAD is now at 832f15d58edc Merge 28769f8d3445682cffb6a138b8ed2927cfa30373 into 8cfe251b13b6b4775ca2914e43453592ff230d61
these 3 derivations will be built:
  /nix/store/ihj88v94flhvj5wvprs5pa89ymym1l0g-17_hexdump-pointer-type.patch.drv
  /nix/store/fqqqbizmwdyc0d5523zvwlrj1svnhjj6-chntpw-140201.drv
  /nix/store/raabkk6bz40h1dxx5f0br00pcqm4pikg-review-shell.drv
building '/nix/store/ihj88v94flhvj5wvprs5pa89ymym1l0g-17_hexdump-pointer-type.patch.drv'...
error: hash mismatch in fixed-output derivation '/nix/store/ihj88v94flhvj5wvprs5pa89ymym1l0g-17_hexdump-pointer-type.patch.drv':
        likely URL: https://git.launchpad.net/ubuntu/+source/chntpw/plain/debian/patches/17_hexdump-pointer-type.patch
         specified: sha256-QHaTNYIyouPSGRjoNsLdfWM0YJCjnIS3+9Cq4MAZWss=
            got:    sha256-ir9LFl8FJq141OwF5SbyVMtjQ1kTMH1NXlHl0XZq7m8=
error: 1 dependencies of derivation '/nix/store/fqqqbizmwdyc0d5523zvwlrj1svnhjj6-chntpw-140201.drv' failed to build
error: 1 dependencies of derivation '/nix/store/raabkk6bz40h1dxx5f0br00pcqm4pikg-review-shell.drv' failed to build
1 package failed to build:
chntpw
```
