From: "Samuel-Martineau" <Samuel-Martineau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/virtualisation/nixos-containers: add systemCallFilter option, remove null checks
Date: Tue, 24 Oct 2023 21:25:55 +0000
Message-ID: <263222.rc1370832152@nixpkgs.nixlore.dev>
In-Reply-To: <263222.rc1370827739@nixpkgs.nixlore.dev>
References: <263222@nixpkgs.nixlore.dev> <263222.rc1370827739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263222#discussion_r1370832152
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

I fully agree with you. I just copied this check from the line just above about `additionalCapabilities`, which has the same type and the same default value. I figured there must be something I didn't understand about validation in Nix. Could you just confirm that this check if unnecessary?
