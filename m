From: "amerinor01" <amerinor01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icestudio: init at unstable-2024-07-11
Date: Fri, 13 Sep 2024 11:56:46 +0000
Message-ID: <326358.rc1758731845@nixpkgs.nixlore.dev>
In-Reply-To: <326358.rc1758718889@nixpkgs.nixlore.dev>
References: <326358@nixpkgs.nixlore.dev> <326358.rc1758718889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326358#discussion_r1758731845
X-GitHub-Login: amerinor01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icestudio/package.nix b/pkgs/by-name/ic/icestudio/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    cp -r dist/tmp $out
> +    mkdir -p $out/share/applications
> +    cp res/AppImage/icestudio.AppDir/Icestudio.desktop $out/share/applications/
> +    substituteInPlace $out/share/applications/Icestudio.desktop \
> +      --replace-fail "/usr/bin/icestudio" "$out/bin/icestudio"

Is considered the makeDesktopItem a better approach? I copied the desktop file since the project already generated it.
