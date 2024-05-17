From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typst: add `updateScript`, run tests
Date: Fri, 17 May 2024 18:25:16 +0000
Message-ID: <312484.rc1605406228@nixpkgs.nixlore.dev>
In-Reply-To: <312484.rc1605396888@nixpkgs.nixlore.dev>
References: <312484@nixpkgs.nixlore.dev> <312484.rc1605396888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312484#discussion_r1605406228
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst/package.nix b/pkgs/by-name/ty/typst/package.nix
> @@ -46,13 +47,23 @@ rustPlatform.buildRustPackage rec {
>      OPENSSL_NO_VENDOR = true;
>    };
>  
> +  # Fix for "Found argument '--test-threads' which wasn't expected, or isn't valid in this context"
> +  postPatch = ''

Hmmm maybe. But I wonder if it'd be better if we fixed this in nixpkgs instead? It seems to be a quite frequent issue:

```
$ grep -r "Found argument '--test-threads'"
pkgs/applications/misc/navi/default.nix:    # error: Found argument '--test-threads' which wasn't expected, or isn't valid in this context
pkgs/applications/version-management/glitter/default.nix:  # error: Found argument '--test-threads' which wasn't expected, or isn't valid in this context
pkgs/servers/search/sonic-server/default.nix:  # Found argument '--test-threads' which wasn't expected, or isn't valid in this context
pkgs/tools/misc/lsd/default.nix:  # Found argument '--test-threads' which wasn't expected, or isn't valid in this context
pkgs/tools/misc/sfz/default.nix:  # error: Found argument '--test-threads' which wasn't expected, or isn't valid in this context
pkgs/tools/text/tidy-viewer/default.nix:  # error: Found argument '--test-threads' which wasn't expected, or isn't valid in this context
pkgs/by-name/ty/typst/package.nix:  # Fix for "Found argument '--test-threads' which wasn't expected, or isn't valid in this context"
```

There's apparently a [`RUST_TEST_THREADS` environment variable](https://manpages.debian.org/bullseye/rustc/rustc.1.en.html#RUST_TEST_THREADS), maybe we should use it instead?
