From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nebula: add CAP_NET_BIND_SERVICE when lighthouse node serves DNS
Date: Mon, 13 Jan 2025 07:35:21 +0000
Message-ID: <353665.rc1912771385@nixpkgs.nixlore.dev>
In-Reply-To: <353665.patch.40567b6b8ddc@nixpkgs.nixlore.dev>
References: <353665@nixpkgs.nixlore.dev> <353665.patch.40567b6b8ddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353665#discussion_r1912771385
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -231,6 +249,10 @@ in
>                ''
>                settings
>            );
> +          capabilities = lib.concatStringsSep " " (
> +            (lib.optional (!settings.tun.disabled) "CAP_NET_ADMIN")

You can get rid of the parens around (lib.optional ..) - ++ is higher precedence than the function call.
