From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/manual-nixpkgs: build nixpkgs on staging and stable branches
Date: Thu, 29 May 2025 18:20:27 +0000
Message-ID: <412102.rc2114508870@nixpkgs.nixlore.dev>
In-Reply-To: <412102.patch.ef1077013b86@nixpkgs.nixlore.dev>
References: <412102@nixpkgs.nixlore.dev> <412102.patch.ef1077013b86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412102#discussion_r2114508870
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -82,8 +82,8 @@ in
>    # CI jobs
>    lib-tests = import ../lib/tests/release.nix { inherit pkgs; };
>    manual-nixos = (import ../nixos/release.nix { }).manual.${system} or null;
> -  manual-nixpkgs = (import ../pkgs/top-level/release.nix { }).manual;
> -  manual-nixpkgs-tests = (import ../pkgs/top-level/release.nix { }).manual.tests;
> +  manual-nixpkgs = (import ../doc { });
> +  manual-nixpkgs-tests = (import ../doc { }).tests;

Why'd this need to change?
