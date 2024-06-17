From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] BuildRustCrate: proc macros must be built for build's platform
Date: Mon, 17 Jun 2024 14:57:36 +0000
Message-ID: <317755.rc1642954590@nixpkgs.nixlore.dev>
In-Reply-To: <317755.patch.fb927d5019d1@nixpkgs.nixlore.dev>
References: <317755@nixpkgs.nixlore.dev> <317755.patch.fb927d5019d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317755#discussion_r1642954590
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
> @@ -46,10 +46,21 @@ let
> [...]
> +            then stdenv.buildPlatform.extensions.sharedLibrary
> +            else stdenv.hostPlatform.extensions.sharedLibrary;
> +
>            filename =
>              if lib.any (x: x == "lib" || x == "rlib") dep.crateType
>              then "${dep.metadata}.rlib"
> -            else "${dep.metadata}${stdenv.hostPlatform.extensions.sharedLibrary}";
> +            else "${dep.metadata}${sharedLibraryExtension}";

```suggestion
            # Adjust lib filename for crates of type proc-macro. Proc macros are compiled/run on the build platform architecture.
            else if (lib.attrByPath [ "procMacro" ] false dep) then "${dep.metadata}${stdenv.buildPlatform.extensions.library}"
            else "${dep.metadata}${stdenv.hostPlatform.extensions.library}";
```
