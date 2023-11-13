From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: deprecate ensurePermissions, fix ensureUsers for postgresql15
Date: Mon, 13 Nov 2023 20:40:52 +0000
Message-ID: <266270.rc1391680367@nixpkgs.nixlore.dev>
In-Reply-To: <266270.rc1391676352@nixpkgs.nixlore.dev>
References: <266270@nixpkgs.nixlore.dev> <266270.rc1391676352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266270#discussion_r1391680367
X-GitHub-Login: RaitoBezarius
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

Yes I explained my goals regarding this and mentioned my plans in the PR body.
I won't leave it like this and introduce proper warnings and keep the same defaults.
