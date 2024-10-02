From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] seabios refactors
Date: Wed, 02 Oct 2024 21:47:44 +0000
Message-ID: <342692.rc1785284171@nixpkgs.nixlore.dev>
In-Reply-To: <342692.rc1785237501@nixpkgs.nixlore.dev>
References: <342692@nixpkgs.nixlore.dev> <342692.rc1785237501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342692#discussion_r1785284171
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seabios/package.nix b/pkgs/by-name/se/seabios/package.nix
> @@ -1,11 +1,37 @@
> [...]
> +  lib,
> +  acpica-tools,
> +  fetchgit,
> +  python3,
> +  stdenv,
> +  writeText,
> +  # Configurable options
> +  ___build-type ? "csm",

Paranoia:

https://github.com/NixOS/nixpkgs/pull/324199#issuecomment-2212422318

there is a small, non-negligible chance of a package having the name `buildType`.
