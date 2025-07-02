From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoSetupHook, rustc: Force frame pointers for !isx86_32
Date: Wed, 02 Jul 2025 12:17:26 +0000
Message-ID: <420797.rc2179904999@nixpkgs.nixlore.dev>
In-Reply-To: <420797.patch.e47867c5e3a1@nixpkgs.nixlore.dev>
References: <420797@nixpkgs.nixlore.dev> <420797.patch.e47867c5e3a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420797#discussion_r2179904999
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -260,6 +260,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        "--enable-use-libcxx"
> +    ]
> +    ++ optionals (!stdenv.hostPlatform.isx86_32) [
> +      # This enables frame pointers for the compiler itself.
> +      #
> +      # Note that when compiling std, frame pointers (or at least leaf frame
> +      # pointers, depending on version) are unconditionally enabled and cannot
> +      # be overriden, so we do not touch that. (Also note this only applies to

```suggestion
      # be overridden, so we do not touch that. (Also note this only applies to
```
