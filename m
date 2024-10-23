From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update platform documentation for the new Darwin SDK pattern
Date: Wed, 23 Oct 2024 00:56:19 +0000
Message-ID: <350395.rc1811611151@nixpkgs.nixlore.dev>
In-Reply-To: <350395.patch.deabb1ff4d30@nixpkgs.nixlore.dev>
References: <350395@nixpkgs.nixlore.dev> <350395.patch.deabb1ff4d30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350395#discussion_r1811611151
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -46,22 +46,189 @@ Some common issues when packaging software for Darwin:
> [...]
> +
> +- Libraries that require a minimum version can propagate an appropriate SDK and `darwinMinVersionHook`. Derivations using that library will automatically use an appropriate SDK and minimum version. Even if the library builds with a newer SDK, it should propagate the minimum supported SDK. Derivations that need a newer SDK can add it to their `buildInputs`.
> +
> +  ```nix
> +  stdenv.mkDerivation {
> +    name = "libfoo-1.2.3";
> +    # ...
> +    buildInputs = [ apple-sdk_15 ]; # Upstream builds with the 15.0 SDK but supports 10.15.

As someone not knowledgeable about Darwin compilation and linkage practices, I don't understand why, if it "supports 10.15", the package is built with sdk_15. Couldn't it be built with 10.15?
