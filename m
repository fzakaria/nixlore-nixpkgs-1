From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: deprecate ensurePermissions, fix ensureUsers for postgresql15
Date: Mon, 13 Nov 2023 04:26:02 +0000
Message-ID: <266270.rc1390614191@nixpkgs.nixlore.dev>
In-Reply-To: <266270.rc1389702498@nixpkgs.nixlore.dev>
References: <266270@nixpkgs.nixlore.dev> <266270.rc1389702498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266270#discussion_r1390614191
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -165,25 +165,13 @@ in
>                '';
>              };
>  
> -            ensurePermissions = mkOption {

I don't like the idea of removing the option outright. There are valid use cases for `ensurePermissions`, that are not affected by the pg15 change. Maybe we can put a warning about this, when the option is used?
