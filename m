From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: deprecate ensurePermissions, fix ensureUsers for postgresql15
Date: Tue, 14 Nov 2023 00:01:48 +0000
Message-ID: <266270.rc1391828344@nixpkgs.nixlore.dev>
In-Reply-To: <266270.rc1391676352@nixpkgs.nixlore.dev>
References: <266270@nixpkgs.nixlore.dev> <266270.rc1391676352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266270#discussion_r1391828344
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/service.nix b/nixos/modules/services/misc/sourcehut/service.nix
> @@ -162,7 +162,7 @@ in
>      postgresql = {
>        database = mkOption {
>          type = types.str;
> -        default = "${srv}.sr.ht";
> +        default = srvsrht;

Making this a map is a possibility. But we'd also run a high risk of just perpetuating the failure that `ensure*` is, if we start designing new DSL without proper thought going into its design.

Maybe better to fix this for now by `ensureDBOwnership = false;` and setting the owner ourselves in `preStart` or whatnot.
