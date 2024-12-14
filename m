From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopeed: init at 1.6.4
Date: Sat, 14 Dec 2024 00:22:08 +0000
Message-ID: <364367.rc1884673357@nixpkgs.nixlore.dev>
In-Reply-To: <364367.patch.3898b1bb6b5f@nixpkgs.nixlore.dev>
References: <364367@nixpkgs.nixlore.dev> <364367.patch.3898b1bb6b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364367#discussion_r1884673357
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopeed/package.nix b/pkgs/by-name/go/gopeed/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    cp -r opt $out/app
> +    cp -r usr/share $out/share
> +
> +    runHook postInstall
> +  '';
> +
> +  preFixup = ''
> +    makeWrapper $out/app/gopeed/gopeed $out/bin/gopeed \

This is in combination with wrapGAppsHook3 causing double wrapping. Please combine those wrappers into one.
