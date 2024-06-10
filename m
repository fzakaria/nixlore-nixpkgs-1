From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshrss-extensions: init
Date: Mon, 10 Jun 2024 11:10:09 +0000
Message-ID: <307459.rc1633067998@nixpkgs.nixlore.dev>
In-Reply-To: <307459.rc1599969656@nixpkgs.nixlore.dev>
References: <307459@nixpkgs.nixlore.dev> <307459.rc1599969656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307459#discussion_r1633067998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/freshrss/default.nix b/pkgs/servers/web-apps/freshrss/default.nix
> @@ -16,26 +17,33 @@ stdenvNoCC.mkDerivation rec {
> [...]
>    '';
> 
> +  postPatch = ''
> +    patchShebangs cli/*.php app/actualize_script.php
> +  '';
> +
> +  passthru.tests = {
> +    inherit (nixosTests) freshrss-sqlite freshrss-pgsql freshrss-http-auth freshrss-none-auth;

good idea to make sure things continue to work
