From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfn-electron: 2.1.3 -> 2.2.0
Date: Fri, 25 Apr 2025 05:29:24 +0000
Message-ID: <401490.rc2059583580@nixpkgs.nixlore.dev>
In-Reply-To: <401490.patch.3910beead2d2@nixpkgs.nixlore.dev>
References: <401490@nixpkgs.nixlore.dev> <401490.patch.3910beead2d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401490#discussion_r2059583580
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gf/gfn-electron/package.nix b/pkgs/by-name/gf/gfn-electron/package.nix
> @@ -17,12 +18,15 @@ buildNpmPackage {
> [...]
>  
> -  npmDepsHash = "sha256-xp9uZAMrsPut91tQD3XfeENr7fXFg2bE89xShG1AcZk=";
> +  npmDepsHash = "sha256-2v5qTTGhdG1EEK8v50LLYz5jE/36lBm1PKQl6HfqhCU=";
>  
> -  nativeBuildInputs = [ makeBinaryWrapper ];
> +  nativeBuildInputs = [
> +    makeBinaryWrapper
> +    (python3.withPackages (ps: with ps; [ setuptools ]))

From the changelog I don't see anything regarding Python. Why is this added?
