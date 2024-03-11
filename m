From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/tests: remove top-level `with` in `lib/tests`
Date: Mon, 11 Mar 2024 20:37:38 +0000
Message-ID: <295020.rc1520402142@nixpkgs.nixlore.dev>
In-Reply-To: <295020.rc1520038795@nixpkgs.nixlore.dev>
References: <295020@nixpkgs.nixlore.dev> <295020.rc1520038795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295020#discussion_r1520402142
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/alias-with-priority-can-override.nix b/lib/tests/modules/alias-with-priority-can-override.nix
> @@ -41,7 +48,7 @@ with lib;
>      # should override the next import.
>      ( { config, lib, ... }:
>        {
> -        enableAlias = lib.mkForce false;
> +        enableAlias = mkForce false;

In general, this would only be relevant when combining two versions of the module system.
On top of that, this is just a test, with no other version of  `lib` in sight.
