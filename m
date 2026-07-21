From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ctranslate2: respect cudaSupport
Date: Tue, 21 Jul 2026 15:39:38 +0000
Message-ID: <398840.rc3623531829@nixpkgs.nixlore.dev>
In-Reply-To: <398840.patch.7183f3587813@nixpkgs.nixlore.dev>
References: <398840@nixpkgs.nixlore.dev> <398840.patch.7183f3587813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398840#discussion_r3623531829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ctranslate2/default.nix b/pkgs/development/python-modules/ctranslate2/default.nix
> @@ -16,10 +16,24 @@
> [...]
> +  ctranslate2-cpp' =
> +    if !cudaSupport then
> +      ctranslate2-cpp
> +    else
> +      ctranslate2-cpp.override {
> +        withCUDA = true;
> +        withCuDNN = true;
> +      };

```suggestion
  ctranslate2-cpp' =
    if cudaSupport then
      ctranslate2-cpp.override {
        withCUDA = true;
        withCuDNN = true;
      }
    else
      ctranslate2-cpp;
```
