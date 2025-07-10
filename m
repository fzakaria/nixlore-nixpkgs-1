From: "hyphenrf" <hyphenrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp3Plugins.resynthesizer3: init at 3.0
Date: Thu, 10 Jul 2025 01:30:19 +0000
Message-ID: <409962.rc2196314259@nixpkgs.nixlore.dev>
In-Reply-To: <409962.patch.085d1e858bda@nixpkgs.nixlore.dev>
References: <409962@nixpkgs.nixlore.dev> <409962.patch.085d1e858bda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409962#discussion_r2196314259
X-GitHub-Login: hyphenrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
> @@ -240,6 +240,36 @@ lib.makeScope pkgs.newScope (
> [...]
> +        Filters/Render/Texture...
> +      */
> +      pname = "resynthesizer";
> +      version = "3.0";
> +      nativeBuildInputs = with pkgs; [
> +        meson
> +        ninja
> +        pkg-config

FYI this `pkg-config` is not needed, `pluginDerivation` already pulls it.
