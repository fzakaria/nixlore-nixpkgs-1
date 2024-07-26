From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/radicle: fix node.listenAddress to support both IPv4 and IPv6
Date: Fri, 26 Jul 2024 03:17:42 +0000
Message-ID: <330021.rc1692437574@nixpkgs.nixlore.dev>
In-Reply-To: <330021.patch.d8401bc5778a@nixpkgs.nixlore.dev>
References: <330021@nixpkgs.nixlore.dev> <330021.patch.d8401bc5778a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330021#discussion_r1692437574
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
> @@ -137,7 +137,7 @@ in
>        node = {
>          listenAddress = mkOption {
>            type = types.str;
> -          default = "0.0.0.0";
> +          default = "[::]";

New knowledge: This will also monitor IPv4 at the same time https://github.com/nodejs/node/issues/9390
