From: "atalii" <atalii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qrtool: 0.8.4 -> 0.8.5
Date: Thu, 30 Nov 2023 21:45:57 +0000
Message-ID: <271234.rc1411298165@nixpkgs.nixlore.dev>
In-Reply-To: <271234.rc1411221423@nixpkgs.nixlore.dev>
References: <271234@nixpkgs.nixlore.dev> <271234.rc1411221423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271234#discussion_r1411298165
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

I'd revert. `rec` is easier to read and used pretty consistently across buildRustPackage invocations.
