From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.llama-cpp-python: enable for Darwin
Date: Mon, 27 Jan 2025 06:58:19 +0000
Message-ID: <374698.rc1930055496@nixpkgs.nixlore.dev>
In-Reply-To: <374698.patch.888795187e29@nixpkgs.nixlore.dev>
References: <374698@nixpkgs.nixlore.dev> <374698.patch.888795187e29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374698#discussion_r1930055496
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
> @@ -99,7 +117,11 @@ buildPythonPackage rec {
>  
>    passthru = {
>      updateScript = gitUpdater { rev-prefix = "v"; };
> -    tests.llama-cpp-python = llama-cpp-python.override { cudaSupport = true; };
> +    tests = lib.optionalAttrs (stdenvTarget.hostPlatform.isLinux) {

```suggestion
    tests = lib.optionalAttrs stdenvTarget.hostPlatform.isLinux {
```
nit
