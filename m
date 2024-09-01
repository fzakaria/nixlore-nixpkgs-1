From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansel: fix build
Date: Sun, 01 Sep 2024 16:29:55 +0000
Message-ID: <338835.rc1740158232@nixpkgs.nixlore.dev>
In-Reply-To: <338835.patch.885106141c06@nixpkgs.nixlore.dev>
References: <338835@nixpkgs.nixlore.dev> <338835.patch.885106141c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338835#discussion_r1740158232
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
> @@ -170,6 +170,11 @@ stdenv.mkDerivation {
>      hardcodeZeroVersion = true;
>    };
>  
> +  # cmake can't find the binary itself
> +  cmakeFlags = [
> +    "-DXsltproc_BIN=${libxslt}/bin/xsltproc"

```suggestion
    (lib.cmakeFeature "Xsltproc_BIN" (lib.getExe' libxslt "xsltproc"))
```
