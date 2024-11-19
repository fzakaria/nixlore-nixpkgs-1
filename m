From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] matlab: init at R2024b
Date: Tue, 19 Nov 2024 03:56:26 +0000
Message-ID: <356831.rc1847605627@nixpkgs.nixlore.dev>
In-Reply-To: <356831.rc1846156739@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev> <356831.rc1846156739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831#discussion_r1847605627
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/matlab/generic.nix b/pkgs/applications/science/math/matlab/generic.nix
> @@ -0,0 +1,105 @@
> [...]
> +
> +let
> +  products = [ "MATLAB" ] ++ withProducts;
> +
> +  # The MATLAB installation isn't 100% deterministic due to how the classpath.txt file is generated.
> +  # But mpm download does appear to be deterministic. So create a fixed output derivation from the
> +  # downloaded files, and then run the installer.
> +  matlab-download = stdenvNoCC.mkDerivation {

This is a nice idea. I've had a go at implementing this.
