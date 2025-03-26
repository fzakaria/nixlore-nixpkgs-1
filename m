From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] froide-govplan: init at 0-unstable-2025-01-27
Date: Wed, 26 Mar 2025 06:39:48 +0000
Message-ID: <349750.rc2013481588@nixpkgs.nixlore.dev>
In-Reply-To: <349750.patch.4a8b7bb45d90@nixpkgs.nixlore.dev>
References: <349750@nixpkgs.nixlore.dev> <349750.patch.4a8b7bb45d90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349750#discussion_r2013481588
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/froide-govplan.nix b/nixos/modules/services/web-apps/froide-govplan.nix
> @@ -0,0 +1,237 @@
> [...]
> +
> +    };
> +
> +    systemd.tmpfiles.rules = [ "d /run/froide-govplan - govplan govplan - -" ];
> +
> +    environment.systemPackages = [ froide-govplan ];
> +
> +    users.users.govplan = {

Why a user is needed ? Can't you use a systemd dynamicUser ?
