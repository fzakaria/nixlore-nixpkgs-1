From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Mon, 08 Sep 2025 15:22:43 +0000
Message-ID: <406847.rc2330586393@nixpkgs.nixlore.dev>
In-Reply-To: <406847.rc2330387406@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.rc2330387406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2330586393
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ente.md b/nixos/modules/services/web-apps/ente.md
> @@ -0,0 +1,181 @@
> [...]
> +  services.nginx = {
> +    recommendedProxySettings = true; # This is important!
> +    virtualHosts."accounts.${domain}".enableACME = true;
> +    virtualHosts."albums.${domain}".enableACME = true;
> +    virtualHosts."api.${domain}".enableACME = true;
> +    virtualHosts."cast.${domain}".enableACME = true;
> +    virtualHosts."photos.${domain}".enableACME = true;
> +  };

Not sure either, some people need `enableACME` others need `useACMEHost` so if it's okay I'd leave it like that for now.
