From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lspce: 1.0.0-unstable-2024-02-03 -> 1.1.0-unstable-2024-07-13
Date: Thu, 18 Jul 2024 01:47:39 +0000
Message-ID: <326981.rc1681976987@nixpkgs.nixlore.dev>
In-Reply-To: <326981.rc1681965305@nixpkgs.nixlore.dev>
References: <326981@nixpkgs.nixlore.dev> <326981.rc1681965305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326981#discussion_r1681976987
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/module.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/module.nix
> @@ -0,0 +1,47 @@
> [...]
> +  fetchFromGitHub,
> +  rustPlatform,
> +}:
> +
> +let
> +  self = rustPlatform.buildRustPackage {
> +    pname = "lspce-module";
> +    version = "1.1.0-unstable-2024-07-13";

I don't think so. The updaters are not so smart to look outside their files, I believe.

But maybe we can modify the updaters to do something like "hey, don't look at me, look to this file, the hashes are there".

P.S.: It is not ofBorg but r-ryantm that does the job. It uses some quick heuristics to update most of packages.
But it always respects an explicitly-set updater script.
