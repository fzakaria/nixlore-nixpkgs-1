From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paper-plane: init at 0.1.0-beta.5
Date: Mon, 05 Feb 2024 09:17:36 +0000
Message-ID: <284804.rc1477876785@nixpkgs.nixlore.dev>
In-Reply-To: <284804.rc1477855919@nixpkgs.nixlore.dev>
References: <284804@nixpkgs.nixlore.dev> <284804.rc1477855919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284804#discussion_r1477876785
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paper-plane/tdlib.nix b/pkgs/by-name/pa/paper-plane/tdlib.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  buildInputs = [ gperf openssl readline zlib ];
> +  nativeBuildInputs = [ cmake ];
> +
> +  # https://github.com/tdlib/td/issues/1974
> +  postPatch = ''
> +    substituteInPlace CMake/GeneratePkgConfig.cmake \
> +      --replace 'function(generate_pkgconfig' \

`replace-fail` is really optional as its very recent change, i would't want to hold this PR up
