From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgrest: init module
Date: Sat, 29 Mar 2025 10:59:59 +0000
Message-ID: <394041.rc2019774665@nixpkgs.nixlore.dev>
In-Reply-To: <394041.rc2019470649@nixpkgs.nixlore.dev>
References: <394041@nixpkgs.nixlore.dev> <394041.rc2019470649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394041#discussion_r2019774665
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgrest.nix b/nixos/modules/services/databases/postgrest.nix
> @@ -0,0 +1,258 @@
> [...]
> +              :::
> +            '';
> +          };
> +
> +          server-port = lib.mkOption {
> +            type = with lib.types; nullOr port;
> +            default = null;
> +            example = "3000";

Just checked: `example = 2342;` gives me `Example: 2342` in the manual whereas `example = "2342"` gives me `Example: "2342"`. TO me this looks like just using an int here is the right thing to do.

I _think_ literalExpression should also work, but I haven't checked this case.
