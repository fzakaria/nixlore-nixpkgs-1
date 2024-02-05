From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: Change update script to have consistent ordering of versions
Date: Mon, 05 Feb 2024 14:47:47 +0000
Message-ID: <275120.rc1478371145@nixpkgs.nixlore.dev>
In-Reply-To: <275120.patch.95a2ac0fd993@nixpkgs.nixlore.dev>
References: <275120@nixpkgs.nixlore.dev> <275120.patch.95a2ac0fd993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275120#discussion_r1478371145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/microsoft-edge/browser.nix b/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
> @@ -180,7 +180,9 @@ stdenv.mkDerivation rec {
>        --add-flags ${lib.escapeShellArg commandLineArgs}
>    '';
>  
> -  passthru.updateScript = ./update.py;
> +  # We only want automatic updates for stable, beta and dev will get updated by the same script
> +  # and are only used for testing.
> +  passthru = {} // lib.optionalAttrs (channel == "stable") { updateScript = ./update.py; };

```suggestion
  passthru = lib.optionalAttrs (channel == "stable") { updateScript = ./update.py; };
```
