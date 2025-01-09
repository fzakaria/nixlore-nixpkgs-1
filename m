From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart-mail: 0.10.7 -> 0.11.1; stalwart-mail.webadmin: 0.1.20 -> 0.1.21
Date: Thu, 09 Jan 2025 12:31:48 +0000
Message-ID: <371532.rc1908711353@nixpkgs.nixlore.dev>
In-Reply-To: <371532.patch.53bdb2b35a12@nixpkgs.nixlore.dev>
References: <371532@nixpkgs.nixlore.dev> <371532.patch.53bdb2b35a12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371532#discussion_r1908711353
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
> @@ -92,19 +92,24 @@ in
> [...]
> +        resource =
> +          let
> +            hasHttpListener = builtins.any (listener: listener.protocol == "http") (
> +              lib.attrValues cfg.settings.server.listener
> +            );
> +          in
> +          {
> +            spam-filter = lib.mkDefault "file://${cfg.package}/etc/stalwart/spamfilter.toml";

This should be swapped, i.e. `spam-filter.resource` not `resource.spam-filter`
