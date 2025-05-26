From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plutosvg: init at 0.0.7
Date: Mon, 26 May 2025 18:08:09 +0000
Message-ID: <410666.rc2107712118@nixpkgs.nixlore.dev>
In-Reply-To: <410666.rc2106916561@nixpkgs.nixlore.dev>
References: <410666@nixpkgs.nixlore.dev> <410666.rc2106916561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410666#discussion_r2107712118
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plutosvg/package.nix b/pkgs/by-name/pl/plutosvg/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ];
> +  propagatedBuildInputs = [
> +    plutovg
> +  ];
> +
> +  cmakeFlags = [ (lib.cmakeBool "BUILD_SHARED_LIBS" enableShared) ];
> +
> +  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;

`validatePkgConfig` checks whether `.pc` file is syntactically correct, while `testMetaPkgConfig` checks that it exports the modules listed in `meta.pkgConfigModules`.
