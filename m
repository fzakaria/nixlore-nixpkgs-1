From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] jansson: adopt; modernize; add more checks
Date: Wed, 12 Jun 2024 05:57:32 +0000
Message-ID: <319221.rc1635855293@nixpkgs.nixlore.dev>
In-Reply-To: <319221.patch.7bde538b0985@nixpkgs.nixlore.dev>
References: <319221@nixpkgs.nixlore.dev> <319221.patch.7bde538b0985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319221#discussion_r1635855293
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jansson/package.nix b/pkgs/by-name/ja/jansson/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    tests.pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "C library for encoding, decoding and manipulating JSON data";
> +    homepage = "https://github.com/akheron/jansson";
> +    changelog = "https://github.com/akheron/jansson/raw/v${finalAttrs.src.rev}/CHANGES";

I think this will give `vv2.14` (double v). Should probably be
```suggestion
    changelog = "https://github.com/akheron/jansson/raw/${finalAttrs.src.rev}/CHANGES";
```
