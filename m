From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.nose: fix, use pep517 builder
Date: Tue, 09 Jul 2024 21:22:19 +0000
Message-ID: <325935.rc1671255457@nixpkgs.nixlore.dev>
In-Reply-To: <325935.patch.8cddfc18c0be@nixpkgs.nixlore.dev>
References: <325935@nixpkgs.nixlore.dev> <325935.patch.8cddfc18c0be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325935#discussion_r1671255457
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nose/default.nix b/pkgs/development/python-modules/nose/default.nix
> @@ -5,23 +5,36 @@
> [...]
>      sha256 = "f1bffef9cbc82628f6e7d7b40d7e255aefaa1adb6a1b1d26c69a8b79e6208a98";
>    };
>  
> +  build-system = [ setuptools ];
> +
> +  patches = [
> +    (fetchpatch2 {
> +      name = "python-nose-py311.patch";

```suggestion
```
