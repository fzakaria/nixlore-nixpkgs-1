From: "Samuel-Martineau" <Samuel-Martineau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/virtualisation/nixos-containers: add systemCallFilter option, remove null checks
Date: Tue, 24 Oct 2023 21:38:57 +0000
Message-ID: <263222.rc1370844427@nixpkgs.nixlore.dev>
In-Reply-To: <263222.rc1370827739@nixpkgs.nixlore.dev>
References: <263222@nixpkgs.nixlore.dev> <263222.rc1370827739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263222#discussion_r1370844427
X-GitHub-Login: Samuel-Martineau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -173,6 +173,9 @@ let
>          ${optionalString (cfg.additionalCapabilities != null && cfg.additionalCapabilities != [])
>            ''--capability="${concatStringsSep "," cfg.additionalCapabilities}"''
>          } \
> +        ${optionalString (cfg.systemCallFilter != null && cfg.systemCallFilter != [])

This check seems to go back to the creation of the `additionalCapabilities` option in 2016 (0d1e1b1810081f8fb6496e2879bfa8326d79e580). However, even at that time, the option already had the same type and default. This is really a mystery for me.
