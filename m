From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/userborn: fix setting hostPlatform
Date: Tue, 04 Feb 2025 08:35:20 +0000
Message-ID: <378940.rc1940725176@nixpkgs.nixlore.dev>
In-Reply-To: <378940.rc1940165682@nixpkgs.nixlore.dev>
References: <378940@nixpkgs.nixlore.dev> <378940.rc1940165682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378940#discussion_r1940725176
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/userborn-immutable-etc.nix b/nixos/tests/userborn-immutable-etc.nix
> @@ -36,8 +36,8 @@ in
>        specialisation.new-generation = {
>          inheritParentConfig = false;
>          configuration = {
> -          nixpkgs = {
> -            inherit (config.nixpkgs) hostPlatform;
> +          nixpkgs.hostPlatform = {
> +            inherit (pkgs.stdenv.hostPlatform) system;

Just to be clear: I have no stakes (or particular interest) in the original PR and was just looking for a quick fix for my tests. I have no objections to reverting the original PR and this one.
