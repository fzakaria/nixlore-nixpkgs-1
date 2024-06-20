From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/hardware/undervolt: Fix several issues
Date: Thu, 20 Jun 2024 19:46:57 +0000
Message-ID: <320288.rc1648053979@nixpkgs.nixlore.dev>
In-Reply-To: <320288.rc1647854909@nixpkgs.nixlore.dev>
References: <320288@nixpkgs.nixlore.dev> <320288.rc1647854909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320288#discussion_r1648053979
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/undervolt.nix b/nixos/modules/services/hardware/undervolt.nix
> @@ -8,6 +8,18 @@ let
> [...]
> +    (cfg.analogioOffset != null) ||
> +    (cfg.tempAc != null) ||
> +    (cfg.tempBat != null) ||
> +    (cfg.p1.limit != null) ||
> +    (cfg.p1.window != null) ||
> +    (cfg.p2.limit != null) ||
> +    (cfg.p2.window != null)
> +  );

Actually, it turns out that just setting turbo is sufficient for the utility to work. Additionally, there were some issues with the way that temperature was handled, which are now fixed.
