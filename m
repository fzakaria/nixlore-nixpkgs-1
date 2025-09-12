From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerfile-language-server: 0.11.0 -> 0.14.1
Date: Fri, 12 Sep 2025 17:55:00 +0000
Message-ID: <398208.rc2345047471@nixpkgs.nixlore.dev>
In-Reply-To: <398208.patch.7ca6f17bd12a@nixpkgs.nixlore.dev>
References: <398208@nixpkgs.nixlore.dev> <398208.patch.7ca6f17bd12a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398208#discussion_r2345047471
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -774,6 +774,7 @@ mapAliases {
>    docker-compose_1 = throw "'docker-compose_1' has been removed because it has been unmaintained since May 2021. Use docker-compose instead."; # Added 2024-07-29
>    docker-distribution = distribution; # Added 2023-12-26
>    docker-sync = throw "'docker-sync' has been removed because it was broken and unmaintained"; # Added 2025-08-26
> +  dockerfile-language-server-nodejs = dockerfile-language-server; # Added 2025-07-18

Let's add a `lib.warnOnInstantiate` warning (see other examples in the same file) saying that this was renamed. We will then clean up the alias eventually - we don't need this permanently.
