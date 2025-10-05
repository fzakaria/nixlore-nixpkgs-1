From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Sun, 05 Oct 2025 16:49:03 +0000
Message-ID: <347353.rc2404566853@nixpkgs.nixlore.dev>
In-Reply-To: <347353.patch.0bf693cb0fb9@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev> <347353.patch.0bf693cb0fb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#discussion_r2404566853
X-GitHub-Login: h7x4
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

Should there be a possibility for multiple workers? No need to do it in this PR since there is no option even referencing it, but maybe it would be nice to leave a todo or something?

Although, if you do plan on making more workers, it might be nice to add `systemd.slices."system-linkwarden"`, and register both units there.
