From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ctranslate2: respect cudaSupport
Date: Sat, 25 Jul 2026 14:07:12 +0000
Message-ID: <398840.rc3650294250@nixpkgs.nixlore.dev>
In-Reply-To: <398840.patch.7183f3587813@nixpkgs.nixlore.dev>
References: <398840@nixpkgs.nixlore.dev> <398840.patch.7183f3587813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398840#discussion_r3650294250
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ctranslate2/default.nix b/pkgs/development/python-modules/ctranslate2/default.nix
> @@ -18,10 +18,24 @@
> [...]
> +  ctranslate2-cpp' =
> +    if cudaSupport then
> +      ctranslate2-cpp.override {
> +        withCUDA = true;
> +        withCuDNN = true;
> +      }
> +    else
> +      ctranslate2-cpp;

```suggestion
  ctranslate2-cpp' = ctranslate2-cpp.override = { inherit cudaSupport };
```

Isn't that all that is required?
