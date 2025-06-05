From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] expo-orbit: init at 2.0.4
Date: Thu, 05 Jun 2025 06:31:53 +0000
Message-ID: <413657.rc2128056732@nixpkgs.nixlore.dev>
In-Reply-To: <413657.patch.f85ca20785a6@nixpkgs.nixlore.dev>
References: <413657@nixpkgs.nixlore.dev> <413657.patch.f85ca20785a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413657#discussion_r2128056732
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/expo-orbit/package.nix b/pkgs/by-name/ex/expo-orbit/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +      runHook preInstall
> +
> +      mkdir -p $out/share $out/bin
> +
> +      mv usr/share/* $out/share
> +      mv usr/lib/expo-orbit $out/share/
> +
> +      ln -s $out/share/expo-orbit/expo-orbit $out/bin/

Does expo-orbit use native extensions? If not, we could use nixpkgs' Electron version.
