From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atticd: init module
Date: Sun, 13 Oct 2024 12:25:18 +0000
Message-ID: <347749.rc1798300978@nixpkgs.nixlore.dev>
In-Reply-To: <347749.rc1797780366@nixpkgs.nixlore.dev>
References: <347749@nixpkgs.nixlore.dev> <347749.rc1797780366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347749#discussion_r1798300978
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/atticd.nix b/nixos/modules/services/networking/atticd.nix
> @@ -0,0 +1,241 @@
> [...]
> +
> +        systemd.services.atticd = {
> +          wantedBy = [ "multi-user.target" ];
> +          after =
> +            [ "network.target" ]
> +            ++ lib.optionals hasLocalPostgresDB [
> +              "postgresql.service"
> +              "nss-lookup.target"

I dropped the nss-lookup-target and made after depend on network-online.target. Furthermore, I also added a requires for postgresql if a local db.
