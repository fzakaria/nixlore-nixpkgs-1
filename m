From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: norisk-client
Date: Wed, 16 Oct 2024 17:26:48 +0000
Message-ID: <348132.c2417464596@nixpkgs.nixlore.dev>
In-Reply-To: <348132@nixpkgs.nixlore.dev>
References: <348132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348132#issuecomment-2417464596
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's a version with `buildRustPackage`, for completness' sake:
> 
> ```nix
> {
>   fetchFromGitHub,
> 
>   fetchNpmDeps,
>   npmHooks,
>   nodejs,
> 
>   rustPlatform,
>   cargo-tauri,
> 
>   pkg-config,
>   wrapGAppsHook3,
> 
>   openssl,
>   libsoup,
>   webkitgtk_4_0,
>   glib-networking,
> }:
> 
> rustPlatform.buildRustPackage rec {
>   pname = "noriskclient-launcher";
>   version = "0.5.10";
> 
>   src = fetchFromGitHub {
>     owner = "NoRiskClient";
>     repo = "noriskclient-launcher";
>     rev = "v${version}";
>     hash = "sha256-WaDAP7Oy28QY4wKVXYW82wN1wCT3QhkBXeUoEiSIfME=";
>   };
> 
>   npmDeps = fetchNpmDeps {
>     name = "${pname}-${version}-npm-deps";
>     inherit src;
>     forceGitDeps = true;
>     hash = "sha256-Rw8iyvnG0tK5b/tJ5fg5aS7HIvFuDHFRuWSpzAEq8uA=";
>   };
> 
>   forceGitDeps = true;
> 
>   makeCacheWritable = true;
> 
>   cargoLock = {
>     lockFile = ./Cargo.lock;
>     outputHashes = {
>       "fix-path-env-0.0.0" = "sha256-kSpWO2qMotpsYKJokqUWCUzGGmNOazaREDLjke4/CtE=";
>       "tauri-plugin-fs-watch-0.0.0" = "sha256-4Y0Vbd14QWqI3NFcgvfMrXVvGvuA1spXibCXpjHdR9s=";
>     };
>   };
> 
>   cargoRoot = "src-tauri";
> 
>   buildAndTestSubdir = cargoRoot;
> 
>   nativeBuildInputs = [
>     npmHooks.npmConfigHook
>     nodejs
> 
>     cargo-tauri.hook
> 
>     pkg-config
>     wrapGAppsHook3
>   ];
> 
>   buildInputs = [
>     openssl
>     libsoup
>     webkitgtk_4_0
>     glib-networking
>   ];
> 
> }
> ```
> 
> I would recommend using this, but that other one is fine too.

Silly to ask but what's the full nix-build command you're running?
