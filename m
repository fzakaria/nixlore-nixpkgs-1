From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paper-plane: init at 0.1.0-beta.5
Date: Thu, 08 Feb 2024 05:01:16 +0000
Message-ID: <284804.rc1482413249@nixpkgs.nixlore.dev>
In-Reply-To: <284804.rc1481978774@nixpkgs.nixlore.dev>
References: <284804@nixpkgs.nixlore.dev> <284804.rc1481978774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284804#discussion_r1482413249
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paper-plane/tdlib.nix b/pkgs/by-name/pa/paper-plane/tdlib.nix
> @@ -0,0 +1,40 @@
> +{ fetchFromGitHub, gperf, openssl, readline, zlib, cmake, lib, stdenv }:

paper-tdlib and nixpkgs tdlib both use same versions of `gperf openssl readline zlib`
if say, new openssl is incompatible, then both tdlib will need to be patched. Thats `an increase in maintenance costs.` 

as for license, if it changed, then in override version license should also be overridden

I think only when there is sufficient differences between versions copy may be warranted. Currently there are no differences apart from src
