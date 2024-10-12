From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atticd: init module
Date: Sat, 12 Oct 2024 21:37:51 +0000
Message-ID: <347749.rc1797780366@nixpkgs.nixlore.dev>
In-Reply-To: <347749.patch.8d4f3f2b3e9e@nixpkgs.nixlore.dev>
References: <347749@nixpkgs.nixlore.dev> <347749.patch.8d4f3f2b3e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347749#discussion_r1797780366
X-GitHub-Login: Shawn8901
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

i know that upstream sets the same, but i dont really see why we need nss just in case we use a local postgres but no remote database.
Isnt nss-lookup.target making sure we can resolve hostnames? if i remember that correctly i think it make sense to run always after nss-lookup.target (or on any non sqlite setup) and not just when we are using a local postgres.

But also for connecting to s3 storage nss-lookup might be useful
