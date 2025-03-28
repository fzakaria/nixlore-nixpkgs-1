From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgrest: init module
Date: Fri, 28 Mar 2025 22:03:06 +0000
Message-ID: <394041.rc2019473583@nixpkgs.nixlore.dev>
In-Reply-To: <394041.rc2019373187@nixpkgs.nixlore.dev>
References: <394041@nixpkgs.nixlore.dev> <394041.rc2019373187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394041#discussion_r2019473583
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgrest.nix b/nixos/modules/services/databases/postgrest.nix
> @@ -0,0 +1,258 @@
> [...]
> +              {
> +                host = "localhost";
> +                dbname = "postgres";
> +              }
> +            '';
> +          };
> +
> +          # This should not be used; use jwtSecretFile instead.

It wouldn't, `internal = true;` prevents this from being part of the man-page (and the code below that does that is IIRC also what's used to generate data for search.nixos.org).
