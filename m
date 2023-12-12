From: "johannwagner" <johannwagner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] irrd: 4.3.0.post1 -> 4.4.2
Date: Tue, 12 Dec 2023 12:21:08 +0000
Message-ID: <271179.rc1423914087@nixpkgs.nixlore.dev>
In-Reply-To: <271179.patch.456fb81283c0@nixpkgs.nixlore.dev>
References: <271179@nixpkgs.nixlore.dev> <271179.patch.456fb81283c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271179#discussion_r1423914087
X-GitHub-Login: johannwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/irrd/default.nix b/pkgs/servers/misc/irrd/default.nix
> @@ -19,31 +20,23 @@ let
>          };
>          doCheck = false;
>        });
> -      starlette = prev.starlette.overridePythonAttrs (oldAttrs: rec {
> -        version = "0.20.4";
> +      flask-sqlalchemy = prev.flask-sqlalchemy.overridePythonAttrs (oldAttrs: rec {
> +        version = "2.5.1";

Would you mind adding a hint, why we do an override here? 
Probably "irrd needs an v2 version of flask-sqlachemy, we package a v3"?
