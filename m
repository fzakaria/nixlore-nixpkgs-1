From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_12: remove
Date: Fri, 15 Nov 2024 07:43:41 +0000
Message-ID: <353158.rc1843314361@nixpkgs.nixlore.dev>
In-Reply-To: <353158.rc1843293919@nixpkgs.nixlore.dev>
References: <353158@nixpkgs.nixlore.dev> <353158.rc1843293919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353158#discussion_r1843314361
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pleroma.nix b/nixos/tests/pleroma.nix
> @@ -205,7 +205,7 @@ import ./make-test-python.nix ({ pkgs, ... }:
>          };
>          postgresql = {
>            enable = true;
> -          package = pkgs.postgresql_12;
> +          package = pkgs.postgresql_13;

I think even for things like LLVM it makes sense to keep tests unpinned: it makes them do their job of spotting regressions when the default is bumped.
