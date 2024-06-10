From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshrss-extensions: init
Date: Mon, 10 Jun 2024 11:09:47 +0000
Message-ID: <307459.rc1633067409@nixpkgs.nixlore.dev>
In-Reply-To: <307459.patch.7c8f7bc948a2@nixpkgs.nixlore.dev>
References: <307459@nixpkgs.nixlore.dev> <307459.patch.7c8f7bc948a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307459#discussion_r1633067409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/freshrss/default.nix b/pkgs/servers/web-apps/freshrss/default.nix
> @@ -16,26 +17,33 @@ stdenvNoCC.mkDerivation rec {
> [...]
>      runHook preInstall
>      mkdir -p $out
>      cp -vr * $out/
> +    cp $overrideConfig $out/constants.local.php
>      runHook postInstall
>    '';
> 
> +  postPatch = ''

Normally, we would place postPatch right after src
