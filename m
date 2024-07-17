From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echidna: 2.2.2 -> 2.2.3
Date: Wed, 17 Jul 2024 14:39:08 +0000
Message-ID: <327511.rc1681177717@nixpkgs.nixlore.dev>
In-Reply-To: <327511.patch.10c44b5ca109@nixpkgs.nixlore.dev>
References: <327511@nixpkgs.nixlore.dev> <327511.patch.10c44b5ca109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327511#discussion_r1681177717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/echidna/default.nix b/pkgs/tools/security/echidna/default.nix
> @@ -1,53 +1,107 @@
> [...]
> -    sha256 = "sha256-l1ILdO+xb0zx/TFM6Am9j5hq1RnIMNf2HU6YvslAj0w=";
> +    sha256 = "sha256-NJ2G6EkexYE4P3GD7PZ+lLEs1dqnoqIB2zfAOD5SQ8M=";
>    };
>  
> -  isLibrary = true;
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/crytic/echidna/compare/v2.2.3...hellwolf:echidna:2913b02.patch";

```suggestion
      url = "https://github.com/crytic/echidna/commit/2913b027d7e793390ed489ef6a47d23ec9b3c800.patch";
```
we want to use a stable URL that is unlikely to change. Also short shas are not meant for longterm.
