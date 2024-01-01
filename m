From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckstation: unstable-2023-09-30 -> 0.1-6292
Date: Mon, 01 Jan 2024 21:23:49 +0000
Message-ID: <277565.rc1439086406@nixpkgs.nixlore.dev>
In-Reply-To: <277565.patch.b3ccaaba994f@nixpkgs.nixlore.dev>
References: <277565@nixpkgs.nixlore.dev> <277565.patch.b3ccaaba994f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277565#discussion_r1439086406
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/duckstation/default.nix b/pkgs/applications/emulators/duckstation/default.nix
> @@ -110,14 +89,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    '';
>  
> -  qtWrapperArgs = [
> -    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath ([ vulkan-loader ] ++ cubeb.passthru.backendLibs)}"
> -  ];
> +  qtWrapperArgs =
> +    let
> +      libs = lib.makeLibraryPath ([

I like my variables well-named:

```suggestion
      libPath = lib.makeLibraryPath ([
```
