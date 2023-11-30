From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qrtool: 0.8.4 -> 0.8.5
Date: Thu, 30 Nov 2023 21:39:10 +0000
Message-ID: <271234.rc1411290125@nixpkgs.nixlore.dev>
In-Reply-To: <271234.rc1411221423@nixpkgs.nixlore.dev>
References: <271234@nixpkgs.nixlore.dev> <271234.rc1411221423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271234#discussion_r1411290125
X-GitHub-Login: philiptaron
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

It won't, no. I thought it was a strictly less powerful version of `rec` (not liable to introduce any other names into the scope other than what I intended) so I picked it. I can revert.

The `finalAttrs` thing is neat but not supported by `buildRustPackage`, as you point out.
