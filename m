From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: clean up and refactor
Date: Mon, 18 Nov 2024 20:19:25 +0000
Message-ID: <357034.rc1847217733@nixpkgs.nixlore.dev>
In-Reply-To: <357034.rc1847144395@nixpkgs.nixlore.dev>
References: <357034@nixpkgs.nixlore.dev> <357034.rc1847144395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357034#discussion_r1847217733
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -73,24 +53,39 @@ let
> [...]
> +  RSTUDIO_VERSION_MINOR = lib.versions.minor version;
> +  RSTUDIO_VERSION_PATCH = lib.versions.patch version;
> +  RSTUDIO_VERSION_SUFFIX = "+" + toString (lib.tail (lib.splitString "+" version));
> +
> +  src = fetchFromGitHub {
> +    owner = "rstudio";
> +    repo = "rstudio";
> +    rev = "v" + version;

Will do later, but wanted the first few commits to be NOOPs
