From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions: include extensions for GNOME 48
Date: Sat, 10 May 2025 08:24:56 +0000
Message-ID: <405612.rc2083027445@nixpkgs.nixlore.dev>
In-Reply-To: <405612.patch.582ffa592e28@nixpkgs.nixlore.dev>
References: <405612@nixpkgs.nixlore.dev> <405612.patch.582ffa592e28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405612#discussion_r2083027445
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/pano/default.nix b/pkgs/desktops/gnome/extensions/pano/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    glib
> +  ];
> +
> +  buildPhase = ''
> +    glib-compile-schemas --strict schemas

When overriding `buildPhase`, you should also provide `runHook preBuild` and `runHook postBuild`. See <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md> for more info.
