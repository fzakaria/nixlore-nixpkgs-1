From: "spk" <spk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformsh: add postInstallCheck
Date: Thu, 23 May 2024 13:20:00 +0000
Message-ID: <313979.rc1611685536@nixpkgs.nixlore.dev>
In-Reply-To: <313979.rc1611670591@nixpkgs.nixlore.dev>
References: <313979@nixpkgs.nixlore.dev> <313979.rc1611670591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313979#discussion_r1611685536
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/platformsh/package.nix b/pkgs/by-name/pl/platformsh/package.nix
> @@ -50,6 +50,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  doInstallCheck = true;
> +
> +  postInstallCheck = ''
> +    stat "''${!outputBin}/bin/${finalAttrs.meta.mainProgram}"

Ah ok but CI did not fail on the MR https://github.com/NixOS/nixpkgs/pull/309681 that changed `bin/platform` by `bin/platformsh`... maybe I don't know about passthru will document myself about it
