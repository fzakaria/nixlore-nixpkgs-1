From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut: init at 2.0.0
Date: Tue, 07 Nov 2023 16:59:41 +0000
Message-ID: <265978.rc1385254066@nixpkgs.nixlore.dev>
In-Reply-To: <265978.patch.2249f4de3466@nixpkgs.nixlore.dev>
References: <265978@nixpkgs.nixlore.dev> <265978.patch.2249f4de3466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265978#discussion_r1385254066
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut/package.nix b/pkgs/by-name/ut/ut/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  cmakeFlags = [
> +    "-DBOOST_UT_ALLOW_CPM_USE=OFF"
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "boost-ext";
> +    repo = "ut";
> +    rev = "v${version}";

Use the [`finalAttrs` idiom](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes).
