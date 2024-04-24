From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectral-language-server: init at 1.0.8
Date: Wed, 24 Apr 2024 02:40:57 +0000
Message-ID: <301730.rc1577160710@nixpkgs.nixlore.dev>
In-Reply-To: <301730.rc1555868946@nixpkgs.nixlore.dev>
References: <301730@nixpkgs.nixlore.dev> <301730.rc1555868946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301730#discussion_r1577160710
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spectral-language-server/package.nix b/pkgs/by-name/sp/spectral-language-server/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +    nativeBuildInputs = [ typescript jq ];
> +
> +    buildPhase = ''
> +      runHook preBuild
> +      cp server/tsconfig.json server/tsconfig.json.bak
> +      jq '.compilerOptions += {"module": "NodeNext", "moduleResolution": "NodeNext"}' server/tsconfig.json.bak > server/tsconfig.json
> +

I learned a lot. I fixed this point out in https://github.com/NixOS/nixpkgs/pull/301730/commits/e5a99c5c320d208b851f44fb75b7bdd3b0a9fdea.
