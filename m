From: "man0lis" <man0lis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-session: init at 0-unstable-2024-01-17
Date: Tue, 05 Dec 2023 15:21:34 +0000
Message-ID: <266339.rc1415800093@nixpkgs.nixlore.dev>
In-Reply-To: <266339.patch.7d758e356c08@nixpkgs.nixlore.dev>
References: <266339@nixpkgs.nixlore.dev> <266339.patch.7d758e356c08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266339#discussion_r1415800093
X-GitHub-Login: man0lis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-session/package.nix b/pkgs/by-name/co/cosmic-session/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace Justfile --replace '#!/usr/bin/env' "#!$(command -v env)"
> +    substituteInPlace Justfile --replace 'target/release/cosmic-session' "target/${rust.lib.toRustTargetSpecShort stdenv.hostPlatform}/release/cosmic-session"
> +    substituteInPlace data/start-cosmic --replace '#!/bin/bash' "${bash}/bin/bash"
> +    substituteInPlace data/start-cosmic --replace '/usr/bin/cosmic-session' "${placeholder "out"}/bin/cosmic-session"
> +    substituteInPlace data/start-cosmic --replace '/usr/bin/dbus-run-session' "${dbus}/bin/dbus-run-ssession"
> +  '';

cosmic-session seems to contain a hardcoded path to xdg-desktop-portal-cosmic
I added this line (and xdg-dekstop-portal-cosmic at the top) to fix this on my machine

`substituteInPlace src/main.rs --replace '/usr/libexec/xdg-desktop-portal-cosmic' "${xdg-desktop-portal-cosmic}/bin/xdg-desktop-portal-cosmic"`
