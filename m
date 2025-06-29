From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-python: drop lib-tests
Date: Sun, 29 Jun 2025 14:57:40 +0000
Message-ID: <421005.rc2173787483@nixpkgs.nixlore.dev>
In-Reply-To: <421005.rc2173781957@nixpkgs.nixlore.dev>
References: <421005@nixpkgs.nixlore.dev> <421005.rc2173781957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421005#discussion_r2173787483
X-GitHub-Login: mweinelt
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

The formatters (`pkgs.formats`) rely heavily on the remarshal package, which can break in python-updates cycles.
