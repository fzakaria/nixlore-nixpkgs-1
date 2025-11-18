From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ersatztv: init at 25.8.0; nixos/ersatztv init module
Date: Tue, 18 Nov 2025 10:02:30 +0000
Message-ID: <348655.rc2537257169@nixpkgs.nixlore.dev>
In-Reply-To: <348655.patch.5cf1b92c066f@nixpkgs.nixlore.dev>
References: <348655@nixpkgs.nixlore.dev> <348655.patch.5cf1b92c066f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348655#discussion_r2537257169
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ersatztv.nix b/nixos/modules/services/misc/ersatztv.nix
> @@ -0,0 +1,132 @@
> [...]
> +        wants = [ "network-online.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +
> +        serviceConfig = {
> +          Type = "simple";
> +          User = cfg.user;
> +          Group = cfg.group;
> +          DynamicUser = cfg.user == "ersatztv" && cfg.group == "ersatztv";

Not necessary, systemd might complain about `DynamicUser=true` with a non-dynamic `User=`/`Group=`, but will not error out.
