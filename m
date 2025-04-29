From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] breseq: init at 0.39.0
Date: Tue, 29 Apr 2025 04:14:28 +0000
Message-ID: <397587.rc2065404524@nixpkgs.nixlore.dev>
In-Reply-To: <397587.patch.cadbfc35a563@nixpkgs.nixlore.dev>
References: <397587@nixpkgs.nixlore.dev> <397587.patch.cadbfc35a563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397587#discussion_r2065404524
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/breseq/package.nix b/pkgs/by-name/br/breseq/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  buildPhase = ''
> +    ./bootstrap.sh
> +    ./configure --prefix=$out/unwrapped
> +    make -s
> +  '';
> +
> +  installPhase = ''

Make sure to surround `installPhase` with `runHook preInstall` and `runHook postInstall`
