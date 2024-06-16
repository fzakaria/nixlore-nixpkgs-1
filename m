From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lrcget: init at 0.4.0
Date: Sun, 16 Jun 2024 17:06:40 +0000
Message-ID: <318068.rc1641921520@nixpkgs.nixlore.dev>
In-Reply-To: <318068.patch.7e0499d43b69@nixpkgs.nixlore.dev>
References: <318068@nixpkgs.nixlore.dev> <318068.patch.7e0499d43b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318068#discussion_r1641921520
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lr/lrcget/package.nix b/pkgs/by-name/lr/lrcget/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +  nativeBuildInputs = [ pkg-config wrapGAppsHook3 copyDesktopItems ];
> +  buildInputs = [ dbus openssl gtk3 webkitgtk alsa-lib ];
> +
> +  # Disable checkPhase, since the project doesn't contain tests
> +  doCheck = false;
> +
> +  postInstall = ''
> +    install -DT icons/128x128@2x.png $out/share/icons/hicolor/128x128@2/apps/lrcget.png

Do we have `@2` in the freedesktop specification? I'm not sure
