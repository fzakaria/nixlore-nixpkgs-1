From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thrive: init at 1.6.0
Date: Sun, 07 Jun 2026 12:26:29 +0000
Message-ID: <521762.rc3369340701@nixpkgs.nixlore.dev>
In-Reply-To: <521762.patch.6fdb1ad63ad5@nixpkgs.nixlore.dev>
References: <521762@nixpkgs.nixlore.dev> <521762.patch.6fdb1ad63ad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521762#discussion_r3369340701
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260607122629.T38HwlgJR71EbWsU5A0qhpNT9ca5n60ImLw0Qu5PpOc@z>

> diff --git a/pkgs/by-name/th/thrive/package.nix b/pkgs/by-name/th/thrive/package.nix
> @@ -0,0 +1,271 @@
> [...]
> +      passthru = {
> +        updateScript = nix-update-script { };
> +      };
> +
> +      postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
> +        install -D -m 644 assets/misc/icon.png \
> +          "$out/share/icons/hicolor/256x256/apps/thrive.png"
> +      '';

Let's just do it in the `installPhase` since we're overriding it anyway
