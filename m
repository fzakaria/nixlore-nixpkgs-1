From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: extension based hardening relaxation
Date: Tue, 12 Nov 2024 07:52:07 +0000
Message-ID: <355010.rc1837625261@nixpkgs.nixlore.dev>
In-Reply-To: <355010.patch.68d964338895@nixpkgs.nixlore.dev>
References: <355010@nixpkgs.nixlore.dev> <355010.patch.68d964338895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355010#discussion_r1837625261
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/postgresql.nix b/nixos/tests/postgresql/postgresql.nix
> @@ -42,6 +52,7 @@ let
>            services.postgresql = {
>              inherit (package) ;

This is a no-op btw. It means inherit nothing from package. The intent here was probably to inherit package, which would require `inherit package` without the parenthesis. But this doesn't make or break the tests either.
