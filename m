From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] earlyoom: Apply security recommendations from package maintainer (First attempt)
Date: Mon, 09 Dec 2024 16:43:59 +0000
Message-ID: <363597.rc1876326853@nixpkgs.nixlore.dev>
In-Reply-To: <363597.patch.46439d2559f6@nixpkgs.nixlore.dev>
References: <363597@nixpkgs.nixlore.dev> <363597.patch.46439d2559f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363597#discussion_r1876326853
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
> @@ -149,25 +149,52 @@ in
> [...]
> +    ProtectKernelModules = "true";
> +    ProtectKernelTunables = "true";
> +    ProtectControlGroups = "true";
> +    RestrictNamespaces = "true";
> +    RestrictRealtime = "true";
> +    LockPersonality = "true";
> +    PrivateNetwork = "true";
> +    IPAddressDeny = "true";

numbers and booleans here can be unquoted AFAIK
