From: "snaakey" <snaakey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Sun, 01 Dec 2024 12:40:14 +0000
Message-ID: <353651.rc1864879429@nixpkgs.nixlore.dev>
In-Reply-To: <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1864879429
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,293 @@
> [...]
> +    users =
> +      lib.mkIf
> +        (
> +          cfg.settings.global.unix_socket_path == null || cfg.group != "conduwuit" || cfg.user != "conduwuit"
> +        )
> +        {
> +          groups.${cfg.group} = lib.mkIf (cfg.group == "conduwuit") { };
> +          users.${cfg.user} = lib.mkIf (cfg.user == "conduwuit") {

This will always create the user and group since `lib.mkIf` returns an empty attrset if the expression is false.
