From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: support setting custom stateDir, user and group
Date: Tue, 15 Oct 2024 00:38:22 +0000
Message-ID: <348534.rc1800270688@nixpkgs.nixlore.dev>
In-Reply-To: <348534.patch.59b354da6476@nixpkgs.nixlore.dev>
References: <348534@nixpkgs.nixlore.dev> <348534.patch.59b354da6476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348534#discussion_r1800270688
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -297,14 +315,14 @@ in
> [...]
>    config = mkIf cfg.enable {
> -    users.users.murmur = {
> +    users.users.murmur = mkIf (cfg.user == "murmur") {
>        description     = "Murmur Service user";
>        home            = cfg.stateDir;
>        createHome      = true;
>        uid             = config.ids.uids.murmur;
>        group           = "murmur";

That needs to be adjusted as well.
