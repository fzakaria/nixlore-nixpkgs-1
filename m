From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Playwright: browser improvements, update
Date: Thu, 02 May 2024 22:39:39 +0000
Message-ID: <298944.rc1588500610@nixpkgs.nixlore.dev>
In-Reply-To: <298944.rc1549867915@nixpkgs.nixlore.dev>
References: <298944@nixpkgs.nixlore.dev> <298944.rc1549867915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298944#discussion_r1588500610
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright-test/default.nix b/pkgs/development/web/playwright-test/default.nix
> @@ -2,7 +2,7 @@
> 
>  {pkgs ? import <nixpkgs> {
>      inherit system;
> -  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs_18"}:
> +  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs_14"}:

I just rebased this PR.

@pbek nodejs_14 is just a default in the auto-generated expression. This expression is normally called in wrapped.nix, where the default pkgs.nodejs attribute is passed in via callPackage. So it doesn't actually use it.

As @kalekseev started to rework the nodejs aspects in https://github.com/NixOS/nixpkgs/pull/302759 I'd like to leave this as is, so that https://github.com/NixOS/nixpkgs/pull/302759 can be rebased after a merge.
