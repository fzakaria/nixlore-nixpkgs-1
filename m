From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/appimage: init
Date: Wed, 13 Mar 2024 00:22:23 +0000
Message-ID: <295452.rc1522300711@nixpkgs.nixlore.dev>
In-Reply-To: <295452.patch.f1019f971971@nixpkgs.nixlore.dev>
References: <295452@nixpkgs.nixlore.dev> <295452.patch.f1019f971971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295452#discussion_r1522300711
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/appimage.nix b/nixos/modules/programs/appimage.nix
> @@ -0,0 +1,36 @@
> [...]
> +let
> +  cfg = config.programs.appimage;
> +  package = pkgs.appimage-run.override {extraPkgs = pkgs: cfg.extraPackages;};
> +in
> +
> +{
> +  options = {
> +    programs.appimage = {

Suggestion: allow to override the package.

Basically `programs.appimage.package`.
