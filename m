From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] phoc: 0.31.0 -> 0.35.0
Date: Fri, 02 Feb 2024 12:29:37 +0000
Message-ID: <285487.rc1475999307@nixpkgs.nixlore.dev>
In-Reply-To: <285487.patch.88e68090c41d@nixpkgs.nixlore.dev>
References: <285487@nixpkgs.nixlore.dev> <285487.patch.88e68090c41d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285487#discussion_r1475999307
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/phoc/default.nix b/pkgs/applications/misc/phoc/default.nix
> @@ -61,23 +50,33 @@ in stdenv.mkDerivation rec {
> [...]
> +  # This patch can be found within the phoc source tree.
> +  wlroots = wlroots.overrideAttrs (old: {
> +    patches = (old.patches or []) ++ [
> +      (stdenvNoCC.mkDerivation {
> +        name = "0001-Revert-layer-shell-error-on-0-dimension-without-anch.patch";
> +        inherit (finalAttrs) src;
> +        preferLocalBuild = true;
> +        allowSubstitutes = false;

What's the rationale behind these two lines?
