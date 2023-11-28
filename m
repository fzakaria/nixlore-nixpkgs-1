From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/maubot: init
Date: Tue, 28 Nov 2023 10:40:15 +0000
Message-ID: <265368.rc1407559511@nixpkgs.nixlore.dev>
In-Reply-To: <265368.patch.00070cf866af@nixpkgs.nixlore.dev>
References: <265368@nixpkgs.nixlore.dev> <265368.patch.00070cf866af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265368#discussion_r1407559511
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/maubot.nix b/nixos/modules/services/matrix/maubot.nix
> @@ -0,0 +1,445 @@
> [...]
> +  ];
> +  parseLocalPostgresDB = db:
> +    let
> +      noSchema = lib.removePrefix "postgresql://" db;
> +      username = builtins.head (lib.splitString "@" noSchema);
> +      database = lib.last (lib.splitString "/" noSchema);
> +    in
> +    if lib.hasInfix ":" username then null else {

Why not split at `:` here to separate out the username? Especially that the database options use `postgresql://username:password@hostname/dbname` as example.
