From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/armagetronad: Add module with NixOS tests
Date: Tue, 27 Feb 2024 15:14:24 +0000
Message-ID: <263765.rc1504414907@nixpkgs.nixlore.dev>
In-Reply-To: <263765.patch.a5c305d170fa@nixpkgs.nixlore.dev>
References: <263765@nixpkgs.nixlore.dev> <263765.patch.a5c305d170fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263765#discussion_r1504414907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/armagetronad.nix b/nixos/modules/services/games/armagetronad.nix
> @@ -0,0 +1,268 @@
> [...]
> +        let
> +          serverId = nameToId serverName;
> +        in
> +        {
> +          "armagetronad-${serverName}" = {
> +            description = "Armagetron Advanced Dedicated Server for ${serverName}";
> +            wants = [ "basic.target" ];
> +            after = [ "basic.target" "network.target" ];

Shouldn't this be multi-user.target, too?
