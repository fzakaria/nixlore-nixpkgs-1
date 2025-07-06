From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [staging-next] Pile of assorted fixes found while rebuilding my flake
Date: Sun, 06 Jul 2025 11:18:19 +0000
Message-ID: <422890.rc2188191339@nixpkgs.nixlore.dev>
In-Reply-To: <422890.rc2188156583@nixpkgs.nixlore.dev>
References: <422890@nixpkgs.nixlore.dev> <422890.rc2188156583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422890#discussion_r2188191339
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/kimageformats/default.nix b/pkgs/kde/frameworks/kimageformats/default.nix
> @@ -15,7 +15,8 @@ mkKdeDerivation {
>    extraBuildInputs = [
>      libheif
>      libjxl
> -    libavif
> +    # FIXME: cmake files are broken, disabled for now
> +    # libavif

Oh I missed that this is `extraBuildInputs`. Should we revert on staging?
