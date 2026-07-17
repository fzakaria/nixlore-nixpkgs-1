From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playdate-sdk: init at 3.1.0
Date: Fri, 17 Jul 2026 11:33:56 +0000
Message-ID: <320806.rc3602791707@nixpkgs.nixlore.dev>
In-Reply-To: <320806.patch.cd7e23422b24@nixpkgs.nixlore.dev>
References: <320806@nixpkgs.nixlore.dev> <320806.patch.cd7e23422b24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320806#discussion_r3602791707
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playdate-sdk/package.nix b/pkgs/by-name/pl/playdate-sdk/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    mkdir -p $out/etc/udev/rules.d
> +    cp $out/share/playdate-sdk/Resources/50-playdate.rules $out/etc/udev/rules.d/
> +
> +    #### icons
> +    install -Dm644 $out/share/playdate-sdk/Resources/date.play.simulator.svg $out/share/icons/hicolor/scalable/apps/PlaydateSimulator.svg
> +
> +    mkdir -p $out/share/applications
> +    cp "''${desktopItems[0]}/share/applications/PlaydateSimulator.desktop" $out/share/applications/

Could also use `copyDesktopItems` in nativeBuildInputs instead.
