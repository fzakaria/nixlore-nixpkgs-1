From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/movim: improve systemd dependency directives
Date: Wed, 12 Mar 2025 05:16:13 +0000
Message-ID: <388750.rc1990586246@nixpkgs.nixlore.dev>
In-Reply-To: <388750.patch.521d3689fbc9@nixpkgs.nixlore.dev>
References: <388750@nixpkgs.nixlore.dev> <388750.patch.521d3689fbc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388750#discussion_r1990586246
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
> @@ -716,8 +716,12 @@ in
>          wantedBy = [ "multi-user.target" ];
>          requiredBy = [ "${phpExecutionUnit}.service" ];
>          before = [ "${phpExecutionUnit}.service" ];
> -        after = lib.optional cfg.database.createLocally dbService;
> +        wants = [
> +          "network.target"

does the data setup need networking?
