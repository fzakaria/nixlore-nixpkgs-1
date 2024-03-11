From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/tests: remove top-level `with` in `lib/tests`
Date: Mon, 11 Mar 2024 16:38:49 +0000
Message-ID: <295020.rc1520043993@nixpkgs.nixlore.dev>
In-Reply-To: <295020.rc1520038795@nixpkgs.nixlore.dev>
References: <295020@nixpkgs.nixlore.dev> <295020.rc1520038795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295020#discussion_r1520043993
X-GitHub-Login: philiptaron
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

I think it's clearer, since instead of two ways of referring to the same symbol, there's just one.

And, it turns out, it's also [more performant](https://github.com/NixOS/nix/issues/9592). That doesn't matter in this file, but as a practice, it's good, in my judgement.
