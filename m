From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whois: add implicit.patch to fix builds with clang 16
Date: Thu, 30 Nov 2023 02:39:09 +0000
Message-ID: <269978.rc1410088794@nixpkgs.nixlore.dev>
In-Reply-To: <269978.patch.cda7e5350c3b@nixpkgs.nixlore.dev>
References: <269978@nixpkgs.nixlore.dev> <269978.patch.cda7e5350c3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269978#discussion_r1410088794
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/whois/default.nix b/pkgs/tools/networking/whois/default.nix
> @@ -11,6 +11,10 @@ stdenv.mkDerivation rec {
>      hash = "sha256-0vQ6GBBtNA6Phlqhl3NZvEJqoyZ1um7VdkpsIRKhsm4=";
>    };
>  
> +  patches = [
> +    ./implicit.patch

```suggestion
    (fetchpatch {
      url = "https://github.com/macports/macports-ports/raw/93de4e9fc1e5e8427bf98f48209e783a5e8fab57/net/whois/files/implicit.patch";
      extraPrefix = "";
      hash = "sha256-ogVylQz//tpXxPNIWIHkhghvToU1z1D1FfnUBdZLyRY=";
    })
```
