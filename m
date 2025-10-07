From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Tue, 07 Oct 2025 11:53:47 +0000
Message-ID: <347353.rc2410370941@nixpkgs.nixlore.dev>
In-Reply-To: <347353.rc2404566853@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev> <347353.rc2404566853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#discussion_r2410370941
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkwarden.nix b/nixos/modules/services/web-apps/linkwarden.nix
> @@ -0,0 +1,295 @@
> [...]
> +      };
> +
> +      serviceConfig = commonServiceConfig // {
> +        ExecStart = startupScript "";
> +      };
> +    };
> +
> +    systemd.services.linkwarden-worker = {

As far as I know there is only support for one worker. The official dockerfile also only runs one.
