From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Fri, 25 Jul 2025 06:44:17 +0000
Message-ID: <406847.rc2230286953@nixpkgs.nixlore.dev>
In-Reply-To: <406847.rc2187856784@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.rc2187856784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2230286953
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ente.nix b/nixos/modules/services/web-apps/ente.nix
> @@ -0,0 +1,362 @@
> [...]
> +          SystemCallFilter = "@system-service";
> +          UMask = "077";
> +
> +          BindReadOnlyPaths = [
> +            "${cfgApi.package}/share/museum/migrations:${dataDir}/migrations"
> +            "${cfgApi.package}/share/museum/mail-templates:${dataDir}/mail-templates"
> +            "${cfgApi.package}/share/museum/web-templates:${dataDir}/web-templates"
> +          ];

Hmm, I mean theoretically they can add new folders like this upstream but I figure it's unlikely. If they do change anything here we probably need to adjust the module anyway
