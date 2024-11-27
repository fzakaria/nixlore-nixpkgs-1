From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Wed, 27 Nov 2024 15:58:28 +0000
Message-ID: <350645.rc1860914372@nixpkgs.nixlore.dev>
In-Reply-To: <350645.rc1860370678@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev> <350645.rc1860370678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#discussion_r1860914372
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pds.nix b/nixos/modules/services/web-apps/pds.nix
> @@ -0,0 +1,232 @@
> [...]
> +    users = {
> +      users.pds = {
> +        group = "pds";
> +        createHome = false;
> +        isSystemUser = true;
> +      };
> +      groups.pds = { };
> +    };

AFAIK after reading the systemd.exec manpage, that wouldn't work since the StateDirectory stores persistant state. Is that incorrect?
