From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Sat, 11 Jan 2025 12:49:25 +0000
Message-ID: <368017.rc1912022515@nixpkgs.nixlore.dev>
In-Reply-To: <368017.patch.8999ddeb1af4@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.patch.8999ddeb1af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1912022515
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengamepadui/package.nix b/pkgs/by-name/op/opengamepadui/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
> +
> +  meta = {
> +    description = "Open source gamepad-native game launcher and overlay";
> +    homepage = "https://github.com/ShadowBlip/OpenGamepadUI";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.linux;

The Makefile of OpenGamepadUI is tied to x86_64, so platforms should be restricted to just `x86_64-linux`.

https://github.com/ShadowBlip/OpenGamepadUI/blob/dccb96705cc622948dbe9f09008d808c3d69b384/Makefile#L111
