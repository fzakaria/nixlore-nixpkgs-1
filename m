From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-python: drop lib-tests
Date: Sun, 29 Jun 2025 14:38:00 +0000
Message-ID: <421005.rc2173781957@nixpkgs.nixlore.dev>
In-Reply-To: <421005.patch.22c3b2e39ff1@nixpkgs.nixlore.dev>
References: <421005@nixpkgs.nixlore.dev> <421005.patch.22c3b2e39ff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421005#discussion_r2173781957
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-python.nix b/pkgs/top-level/release-python.nix
> @@ -49,7 +49,6 @@ let
>    );
>  
>    jobs = {
> -    lib-tests = import ../../lib/tests/release.nix { inherit pkgs; };
>      pkgs-lib-tests = import ../pkgs-lib/tests { inherit pkgs; };

I take it that there is a good reason for `pkgs-lib-tests`, though? If so, maybe add a comment? Because it's not clear to me immediately. At first glance - those should be tested elsewhere (`release.nix`) as well.
