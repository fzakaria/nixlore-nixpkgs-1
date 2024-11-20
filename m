From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poac: 0.5.1 -> 0.10.1
Date: Wed, 20 Nov 2024 19:32:25 +0000
Message-ID: <342790.rc1850874467@nixpkgs.nixlore.dev>
In-Reply-To: <342790.patch.674fcaeea113@nixpkgs.nixlore.dev>
References: <342790@nixpkgs.nixlore.dev> <342790.patch.674fcaeea113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342790#discussion_r1850874467
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poac/package.nix b/pkgs/by-name/po/poac/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ];
> +  buildInputs = [
> +    libgit2
> +    fmt
> +    tbb_2021_11
> +    nlohmann_json
> +    curl
> +    git

the output does not reference git. Is it really a buildInput ? if it is only used as an executable during build, then add it to nativeBuildInputs. setting `strictDeps=true;` (which I recommend) avoids mixing buildInputs and nativeBuildInputs.
