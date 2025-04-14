From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] min-ed-launcher: init at 0.11.3
Date: Mon, 14 Apr 2025 19:37:35 +0000
Message-ID: <386645.rc2042820272@nixpkgs.nixlore.dev>
In-Reply-To: <386645.patch.8c09d46a1182@nixpkgs.nixlore.dev>
References: <386645@nixpkgs.nixlore.dev> <386645.patch.8c09d46a1182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386645#discussion_r2042820272
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/min-ed-launcher/package.nix b/pkgs/by-name/mi/min-ed-launcher/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "rfvgyhn";
> +    repo = "min-ed-launcher";
> +    tag = "v${version}";
> +    hash = "sha256-p970rsDyqXBbxo18q/ocNRkBKBq2CwJA3tAfDicrTOE=";
> +
> +    leaveDotGit = true; # During build the current commit is appended to the version

informational: some git sources are not very reproducible with this option set. Make sure to monitor build failures for this package once it's merged. If it fails to reproduce, you might have to patch out the build feature depending on this.
