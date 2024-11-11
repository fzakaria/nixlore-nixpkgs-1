From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Mon, 11 Nov 2024 19:15:32 +0000
Message-ID: <355116.rc1837096359@nixpkgs.nixlore.dev>
In-Reply-To: <355116.r2427983198@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev> <355116.r2427983198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#discussion_r1837096359
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/slicer3d/default.nix b/pkgs/applications/science/biology/slicer3d/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +    cp -r . $out
> +    mkdir $out/share/applications/
> +    cp ${desktopItem}/share/applications/* $out/share/applications/
> +    runHook postInstall
> +  '';
> +  meta = with lib; {
> +    description = "Multi-platform, free open source software for visualization and image computing.";
> +    mainProgram = "Slicer3D";

Please add `meta.sourceProvenance = lib.sourceTypes.binaryNativeCode`
