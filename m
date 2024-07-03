From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eudic: init at 13.5.2
Date: Wed, 03 Jul 2024 16:22:21 +0000
Message-ID: <322461.rc1664457897@nixpkgs.nixlore.dev>
In-Reply-To: <322461.rc1663520756@nixpkgs.nixlore.dev>
References: <322461@nixpkgs.nixlore.dev> <322461.rc1663520756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322461#discussion_r1664457897
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/eudic/package.nix b/pkgs/by-name/eu/eudic/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +, mesa
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "eudic";
> +  version = "13.5.2";
> +
> +  src = fetchurl {

Negative, I'm not sure if it was my mistake, but neither I use stripRoot or not (on the base on remove unpack), it still incapable to unpack the packages, or I just say it couldn't pass unpackPhase with a kind of display like this.

```
trying https://www.eudic.net/download/eudic.deb?v=13.5.2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   170  100   170    0     0   1274      0 --:--:-- --:--:-- --:--:--  1278
100  205M  100  205M    0     0  2480k      0  0:01:24  0:01:24 --:--:-- 5543k
unpacking source archive /build/eudic.deb?v=13.5.2
do not know how to unpack source archive /build/eudic.deb?v=13.5.2
error: builder for '/nix/store/9jyj3kiigwifw7hq2gs287g2c115kvnz-source.drv' failed with exit code 1;
       last 8 log lines:
       >
       > trying https://www.eudic.net/download/eudic.deb?v=13.5.2
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       > 100   170  100   170    0     0   1274      0 --:--:-- --:--:-- --:--:--  1278
       > 100  205M  100  205M    0     0  2480k      0  0:01:24  0:01:24 --:--:-- 5543k
       > unpacking source archive /build/eudic.deb?v=13.5.2
       > do not know how to unpack source archive /build/eudic.deb?v=13.5.2
       For full logs, run 'nix log /nix/store/9jyj3kiigwifw7hq2gs287g2c115kvnz-source.drv'.
error: 1 dependencies of derivation '/nix/store/nm0xxp79vp2avwl8c5q18wbharnn3cf8-eudic-13.5.2.drv' failed to build     
```

After my searching, the original tarball is like this:
dpkg-deb -c ./eudic.deb: http://fars.ee/WO-7

If you just simply use package management tools to peel it layer by layer.
- eudic.deb
  - control.tar.xz
  - data.tar.xz
    - /usr ...
