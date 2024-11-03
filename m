From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: revise Darwin SDK documentation
Date: Sun, 03 Nov 2024 17:30:51 +0000
Message-ID: <353439.rc1827028316@nixpkgs.nixlore.dev>
In-Reply-To: <353439.patch.b8b4cdc90390@nixpkgs.nixlore.dev>
References: <353439@nixpkgs.nixlore.dev> <353439.patch.b8b4cdc90390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353439#discussion_r1827028316
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -59,79 +57,59 @@ Some common issues when packaging software for Darwin:
> [...]
>    }
>    ```
> -  The package `xcbuild` can be used to build projects that really depend on Xcode. However, this replacement is not 100% compatible with Xcode and can occasionally cause issues.
>  
> -  Note: Some packages may hardcode an absolute path to `xcrun`, `xcodebuild`, or `xcode-select`. Those paths should be removed or replaced.
> +#### Package requires `xcodebuild`
> +
> +The xcbuild package provides an `xcodebuild` command for packages that really depend on Xcode. This replacement is not 100% compatible and may run into some issues, but it is able to build many packages. To use `xcodebuild`, add `xcbuildHook` to your package’s `nativeBuildInputs`. It will provide a `buildPhase` for your derivation. You can use `xcbuildFlags` to specify flags to `xcodebuild` such as the required schema. If a schema has spaces in its name, you must set `__structuredAttrs` to `true`. See MoltenVK for an example of setting up xcbuild.

We should also mention absolute paths to `/usr/bin/xcodebuild` and `/usr/libexec/PlistBuddy`, as they’re quite frequent.
