From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sideswap: init at 1.8.0
Date: Mon, 09 Jun 2025 01:31:25 +0000
Message-ID: <415100.rc2134901817@nixpkgs.nixlore.dev>
In-Reply-To: <415100@nixpkgs.nixlore.dev>
References: <415100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415100#discussion_r2134901817
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsideswap-client/default.nix b/pkgs/by-name/li/libsideswap-client/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    url = "https://github.com/sideswap-io/sideswap_rust.git";
> +    rev = "0ba7485f77c86d1a6ae64a0cfedba22afe4ed98a";
> +    sha256 = "sha256-ARtvXY/bbZ9jdOmwRp7KykokJLKReAGzFzyCXaSYNwA=";
> +
> +    # We need to have .git, otherwise sideswap_client fails to build:
> +    # could not find repository at '/build/source/sideswap_client'.
> +    deepClone = false;
> +    leaveDotGit = true;

I'll investigate if this can be avoided. Originally, when I used `fetchFromGithub`, the built failed because some module (IIUC, git2 crate) tried to access .git directory and failed.
