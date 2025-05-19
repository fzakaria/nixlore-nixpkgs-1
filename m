From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filebrowser: init module
Date: Mon, 19 May 2025 17:35:00 +0000
Message-ID: <407981.rc2096209988@nixpkgs.nixlore.dev>
In-Reply-To: <407981.patch.d59ac790fd3c@nixpkgs.nixlore.dev>
References: <407981@nixpkgs.nixlore.dev> <407981.patch.d59ac790fd3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407981#discussion_r2096209988
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filebrowser.nix b/nixos/modules/services/web-apps/filebrowser.nix
> @@ -0,0 +1,196 @@
> [...]
> +            in
> +            utils.escapeSystemdExecArgs args;
> +
> +          StateDirectory = cfg.stateDir;
> +          WorkingDirectory = cfg.settings.root;
> +
> +          User = cfg.user;
> +          Group = cfg.group;

Can't we use `DynamicUser` instead?
