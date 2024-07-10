From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: Fix pkg-config file
Date: Wed, 10 Jul 2024 19:46:20 +0000
Message-ID: <326156.rc1672848472@nixpkgs.nixlore.dev>
In-Reply-To: <326156.patch.b16ed17b6efa@nixpkgs.nixlore.dev>
References: <326156@nixpkgs.nixlore.dev> <326156.patch.b16ed17b6efa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326156#discussion_r1672848472
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libarchive/default.nix b/pkgs/development/libraries/libarchive/default.nix
> @@ -39,6 +40,15 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    outputs = [ "out" "lib" "dev" ];
>  
> +  patches = [
> +    # https://github.com/libarchive/libarchive/pull/2268
> +    (fetchpatch {
> +      name = "fix-pkg-config.patch";

```suggestion
      name = "libarchive-fix-pkg-config.patch";
```
So the store path gives you the right idea.
