From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] eb-garamond: add TTF and WOFF
Date: Mon, 20 Jan 2025 12:31:52 +0000
Message-ID: <375307.rc1922333891@nixpkgs.nixlore.dev>
In-Reply-To: <375307.rc1922330824@nixpkgs.nixlore.dev>
References: <375307@nixpkgs.nixlore.dev> <375307.rc1922330824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375307#discussion_r1922333891
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eb/eb-garamond/package.nix b/pkgs/by-name/eb/eb-garamond/package.nix
> @@ -1,23 +1,31 @@
> [...]
>  
> -  src = fetchzip {
> -    url = "https://bitbucket.org/georgd/eb-garamond/downloads/EBGaramond-${version}.zip";
> -    hash = "sha256-P2VCLcqcMBBoTDJyRLP9vlHI+jE0EqPjPziN2MJbgEg=";
> +  src = fetchFromGitHub {
> +    owner = "georgd";
> +    repo = "EB-Garamond";
> +    rev = "d04d0f9da";

I'm aware this causes issues with the build script, but we usually don't fetch by commit hash if a tag is available. Can you pass a dummy value (or even just version string) as commit rev to the makefile instead?
