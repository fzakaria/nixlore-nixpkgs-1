From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spectacle: use minimal opencv
Date: Sun, 26 May 2024 09:25:52 +0000
Message-ID: <314691.rc1615141184@nixpkgs.nixlore.dev>
In-Reply-To: <314691.rc1615028768@nixpkgs.nixlore.dev>
References: <314691@nixpkgs.nixlore.dev> <314691.rc1615028768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314691#discussion_r1615141184
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/spectacle/default.nix b/pkgs/kde/gear/spectacle/default.nix
> @@ -7,6 +7,13 @@
> [...]
>  
> -  extraBuildInputs = [qtwayland qtmultimedia opencv];
> +  extraBuildInputs = [
> +    qtwayland
> +    qtmultimedia
> +    # https://invent.kde.org/graphics/spectacle/-/blob/master/CMakeLists.txt?ref_type=heads#L83
> +    ((opencv.override { runAccuracyTests = false; }).overrideAttrs ({ cmakeFlags, ... }: {
> +      cmakeFlags = cmakeFlags ++ [ "-DBUILD_LIST=core,imgproc" ];

That's a good idea. Then also the override will be more minimal.
