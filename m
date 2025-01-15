From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shopify-cli: 3.69.3 -> 3.72.2
Date: Wed, 15 Jan 2025 16:16:02 +0000
Message-ID: <369278.rc1916960961@nixpkgs.nixlore.dev>
In-Reply-To: <369278.patch.93639f7ec603@nixpkgs.nixlore.dev>
References: <369278@nixpkgs.nixlore.dev> <369278.patch.93639f7ec603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369278#discussion_r1916960961
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shopify-cli/package.nix b/pkgs/by-name/sh/shopify-cli/package.nix
> @@ -1,24 +1,33 @@
> [...]
> -buildNpmPackage {
> +{
> +  lib,
> +  testers,
> +  shopify-cli,
> +  fetchFromGitHub,
> +  stdenv,
> +  pnpm,

Most likely you need to change `pnpm` to `pnpm_9`. Since #371832, it points to `pnpm_10` instead of `pnpm_9`.
