From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.guillotine: package manually
Date: Thu, 27 Jun 2024 08:12:30 +0000
Message-ID: <322835.rc1656673435@nixpkgs.nixlore.dev>
In-Reply-To: <322835.patch.b6ae22c2417f@nixpkgs.nixlore.dev>
References: <322835@nixpkgs.nixlore.dev> <322835.patch.b6ae22c2417f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322835#discussion_r1656673435
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/guillotine/default.nix b/pkgs/desktops/gnome/extensions/guillotine/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    extensionUuid = "guillotine@fopdoodle.net";
> +    extensionPortalSlug = "guillotine";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/gnome-shell/extensions/guillotine@fopdoodle.net
> +    cp -R schemas "$out/share/gnome-shell/extensions/guillotine@fopdoodle.net"

`gschemas.compiled` file is platform-specific so you need to remove it and recompile it using `glib-compile-schemas`.
