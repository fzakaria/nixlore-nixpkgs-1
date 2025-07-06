From: "nicegamer7" <nicegamer7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Sun, 06 Jul 2025 00:23:36 +0000
Message-ID: <406847.rc2187856784@nixpkgs.nixlore.dev>
In-Reply-To: <406847.patch.84d7ec6875a4@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.patch.84d7ec6875a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2187856784
X-GitHub-Login: nicegamer7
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

Is there any possibility that there will be more of these added in the future? I'm wondering if there's a way to avoid needing to keep this list in sync with upstream changes?
