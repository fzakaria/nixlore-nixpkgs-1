From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-vanity-hash: fix build and execution
Date: Fri, 26 Apr 2024 14:35:34 +0000
Message-ID: <306993.rc1581128396@nixpkgs.nixlore.dev>
In-Reply-To: <306993.patch.59e27c1915d9@nixpkgs.nixlore.dev>
References: <306993@nixpkgs.nixlore.dev> <306993.patch.59e27c1915d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306993#discussion_r1581128396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-vanity-hash/default.nix b/pkgs/applications/version-management/git-vanity-hash/default.nix
> @@ -24,5 +24,10 @@ rustPlatform.buildRustPackage rec {
>      license = [ licenses.mit ];
>      maintainers = [ maintainers.kaction ];
>      mainProgram = "git-vanity-hash";
> +    # Broken due to ancient dependency rusc-serialize
> +    # https://hydra.nixos.org/build/256865980/nixlog/2
> +    # Potential fix submitted upstream
> +    # https://github.com/prasmussen/git-vanity-hash/pull/2

Why not fetch the patch instead?
