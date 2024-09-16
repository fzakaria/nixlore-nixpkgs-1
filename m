From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: allow strings for `addresses`
Date: Mon, 16 Sep 2024 13:36:00 +0000
Message-ID: <342307.rc1761174504@nixpkgs.nixlore.dev>
In-Reply-To: <342307.patch.1967ca85780c@nixpkgs.nixlore.dev>
References: <342307@nixpkgs.nixlore.dev> <342307.patch.1967ca85780c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342307#discussion_r1761174504
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -2470,6 +2470,7 @@ let
>      address = mkOption {
>        default = [ ];
>        type = types.listOf types.str;
> +      apply = warn "`systemd.network.networks.\"${name}\".address` is deprecated, use  `systemd.network.networks.\"${name}\".addresses` instead.";

Went this route since `mkRenamedOptionModule` seems broken for submodules: https://github.com/NixOS/nixpkgs/issues/96006
