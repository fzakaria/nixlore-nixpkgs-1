From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rlama: 0.1.30 -> 0.1.36
Date: Wed, 21 May 2025 12:00:44 +0000
Message-ID: <407553.rc2100109959@nixpkgs.nixlore.dev>
In-Reply-To: <407553.patch.2844ea446c9f@nixpkgs.nixlore.dev>
References: <407553@nixpkgs.nixlore.dev> <407553.patch.2844ea446c9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407553#discussion_r2100109959
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rl/rlama/package.nix b/pkgs/by-name/rl/rlama/package.nix
> @@ -37,25 +38,41 @@ buildGoModule rec {
> [...]
>  
> +  # Run only unit tests for core packages; skip e2e tests that require Ollama
> +  checkPhase = ''
> +    go test -v ./internal/domain/... ./pkg/vector/... ./internal/repository/...
> +  '';
> +
>    postInstall = ''
>      wrapProgram $out/bin/rlama \

Perhaps you can switch to makeBinaryWrapper?
