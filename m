From: "nobbele" <nobbele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhydrogen: init at 0-unstable-2025-04-06 (bbca575b)
Date: Tue, 08 Apr 2025 23:24:10 +0000
Message-ID: <397183.rc2034160422@nixpkgs.nixlore.dev>
In-Reply-To: <397183.patch.a17269996591@nixpkgs.nixlore.dev>
References: <397183@nixpkgs.nixlore.dev> <397183.patch.a17269996591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397183#discussion_r2034160422
X-GitHub-Login: nobbele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libhydrogen/package.nix b/pkgs/by-name/li/libhydrogen/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  checkPhase = ''
> +    tests/tests
> +  '';
> +
> +  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
> +
> +  meta = with lib; {

I was told by another commenter to not use `with lib;` due to evaluation performance.
