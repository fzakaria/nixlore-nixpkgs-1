From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/azure: move image-specific configs from azure-common to azure-image, fix console output
Date: Tue, 21 Jan 2025 12:36:39 +0000
Message-ID: <359365.rc1923653039@nixpkgs.nixlore.dev>
In-Reply-To: <359365.patch.1460db45f63a@nixpkgs.nixlore.dev>
References: <359365@nixpkgs.nixlore.dev> <359365.patch.1460db45f63a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359365#discussion_r1923653039
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/waagent.nix b/nixos/modules/virtualisation/waagent.nix
> @@ -192,6 +192,15 @@ let
>              If set to `null`, the system defaults are used.
>            '';
>          };
> +
> +        OpensslPath = lib.mkOption {

Can we patch the waagent source to pick up `openssl` from the $PATH we already provide it with, as written in https://github.com/NixOS/nixpkgs/pull/362101#issuecomment-2602436504?

This feels cleaner than adding a NixOS option here.
