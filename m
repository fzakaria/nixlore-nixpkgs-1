From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Sat, 18 Oct 2025 21:06:49 +0000
Message-ID: <424464.rc2442601882@nixpkgs.nixlore.dev>
In-Reply-To: <424464.rc2441736407@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev> <424464.rc2441736407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#discussion_r2442601882
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/plugins/main-repo-plugin-builder.nix b/pkgs/by-name/na/navidrome/plugins/main-repo-plugin-builder.nix
> @@ -0,0 +1,27 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  navidrome,
> +}:
> +
> +# Builds plugins from the navidrome example folder
> +buildGo124Module rec {

Easiest way is probably to just set `passthru.buildGoModule = buildGo124Module` in the `navidrome` package, and then call `pkgs.navidrome.buildGoModule` here.
