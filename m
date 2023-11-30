From: "atalii" <atalii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qrtool: 0.8.4 -> 0.8.5
Date: Thu, 30 Nov 2023 20:24:02 +0000
Message-ID: <271234.rc1411221423@nixpkgs.nixlore.dev>
In-Reply-To: <271234.patch.f5100278dfdc@nixpkgs.nixlore.dev>
References: <271234@nixpkgs.nixlore.dev> <271234.patch.f5100278dfdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271234#discussion_r1411221423
X-GitHub-Login: atalii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qr/qrtool/package.nix b/pkgs/by-name/qr/qrtool/package.nix
> @@ -2,27 +2,42 @@
> [...]
> +, asciidoctor
> +, installShellFiles
> +}: let
> +  name = "qrtool";
> +  version = "0.8.5";
> +in rustPlatform.buildRustPackage {
> +  pname = name;
> +  inherit version;

I believe `rec` is preferred for buildRustPackage; it's used throughout [the Rust-specific docs](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md). let-in won't provide the utility of `(finalAttrs: {...})`, as it isn't aware of overriding. (At least, not that I know of.)
