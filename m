From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 10 Jul 2025 13:50:54 +0000
Message-ID: <402019.rc2197793217@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.4d51025664ad@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.4d51025664ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2197793217
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanorpc/package.nix b/pkgs/by-name/na/nanorpc/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    hash = "sha256-glCffr7JtY5H3NbiPPnYQB10CKfU58isPz498qgKhck=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_EXAMPLE" true)
> +    (lib.cmakeBool "BUILD_TESTS" true)

These should be run in `checkPhase`.
