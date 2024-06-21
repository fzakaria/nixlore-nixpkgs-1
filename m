From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lrcget: init at 0.4.0
Date: Fri, 21 Jun 2024 05:54:35 +0000
Message-ID: <318068.rc1648449864@nixpkgs.nixlore.dev>
In-Reply-To: <318068.patch.7e0499d43b69@nixpkgs.nixlore.dev>
References: <318068@nixpkgs.nixlore.dev> <318068.patch.7e0499d43b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318068#discussion_r1648449864
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lr/lrcget/package.nix b/pkgs/by-name/lr/lrcget/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  postPatch = ''
> +    cp -r $frontend ./frontend
> +
> +    substituteInPlace tauri.conf.json --replace-fail '"distDir": "../dist"' '"distDir": "./frontend"'
> +  '';
> +
> +  nativeBuildInputs = [ pkg-config wrapGAppsHook3 copyDesktopItems ];
> +  buildInputs = [ dbus openssl gtk3 webkitgtk alsa-lib ];

```suggestion

  buildInputs = [ dbus openssl gtk3 webkitgtk alsa-lib ];
```
