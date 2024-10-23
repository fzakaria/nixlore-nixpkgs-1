From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update platform documentation for the new Darwin SDK pattern
Date: Wed, 23 Oct 2024 01:34:28 +0000
Message-ID: <350395.rc1811636537@nixpkgs.nixlore.dev>
In-Reply-To: <350395.rc1811608938@nixpkgs.nixlore.dev>
References: <350395@nixpkgs.nixlore.dev> <350395.rc1811608938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350395#discussion_r1811636537
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -46,22 +46,189 @@ Some common issues when packaging software for Darwin:
> [...]
> +  stdenv.mkDerivation {
> +    name = "foo-1.2.3";
> +    # ...
> +    buildInputs = [ apple-sdk_15 (darwinMinVersionHook "10.15") ]; # Upstream builds with the 15.0 SDK but supports 10.15.
> +  }
> +  ```
> +
> +- Libraries that require a minimum version can propagate an appropriate SDK and `darwinMinVersionHook`. Derivations using that library will automatically use an appropriate SDK and minimum version. Even if the library builds with a newer SDK, it should propagate the minimum supported SDK. Derivations that need a newer SDK can add it to their `buildInputs`.

This is a suggestion that libraries can propagate their required SDK/version to derivations that depend on them.

For example: https://github.com/NixOS/nixpkgs/blob/723e1a67de2e381de6b5366e6162f237b1dd7be5/pkgs/development/libraries/qt-6/default.nix#L34-L41

Per the linked documentation, Qt 6 supports macOS 12–15 and supports building with the 15.0 SDK. Qt itself is built with the 15.0 SDK, but it propagates a `darwinMinVersionHook` of 12.0 for the minimum version and the corresponding `apple-sdk_12`. If you use Qt, you get the minimum supported SDK and minimum verison that you need.

The primary value of setting a deployment target is it eliminates the requirement to check for any API of that version or older. If you want to use an API from 11.3 when using a 12.0 deployment target, you just can. Otherwise, if you want to use a newer API, you should check whether it’s available. (It’s an error not to do it in Swift but only a warning in C and C++.)

https://developer.apple.com/tutorials/app-dev-training/adopting-new-api-features
