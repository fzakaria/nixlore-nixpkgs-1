From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: revise Darwin SDK documentation
Date: Sun, 03 Nov 2024 17:33:13 +0000
Message-ID: <353439.rc1827028716@nixpkgs.nixlore.dev>
In-Reply-To: <353439.patch.b8b4cdc90390@nixpkgs.nixlore.dev>
References: <353439@nixpkgs.nixlore.dev> <353439.patch.b8b4cdc90390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353439#discussion_r1827028716
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -59,79 +57,59 @@ Some common issues when packaging software for Darwin:
> [...]
> -  ```nix
> -  stdenv.mkDerivation {
> -    name = "libfoo-1.2.3";
> -    # ...
> -    buildInputs = [ apple-sdk_15 ]; # Uses the 15.0 SDK instead of the default SDK for the platform.
> -  }
> -  ```
> +The SDK is a package, and it can be propagated. However, most packages should *not* do this. The exception is compilers. When you propagate an SDK, it becomes part of your derivation’s public API, and changing the SDK or removing it can be a breaking change. That is why propagating it is only recommended for compilers.

This should go below stuff like minimum versions and be combined with the section on propagating a minimum version, I think. Most users will never have to think about this. We should also clarify that even for language toolchains you should only do this if actually necessary.
