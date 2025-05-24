From: "tboerger" <tboerger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-get-all: init at 1.4.1
Date: Sat, 24 May 2025 19:34:49 +0000
Message-ID: <409704.rc2105912963@nixpkgs.nixlore.dev>
In-Reply-To: <409704.rc2105896517@nixpkgs.nixlore.dev>
References: <409704@nixpkgs.nixlore.dev> <409704.rc2105896517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409704#discussion_r2105912963
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-get-all/package.nix b/pkgs/by-name/ku/kubectl-get-all/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-fVe9PY5MFX6Yc31dLi6C1bXZ39Em+Piq4EWoQce8srY=";
> +  };
> +
> +  vendorHash = "sha256-ifOKYXgIZcKT1jov5cGBtH3IdZBVBqHO/JNkMlDXops=";
> +
> +  postInstall = ''
> +    mv $out/bin/kubectl-get-all $out/bin/kubectl-get_all

This is conventional for kubectl plugins which contain dashes. If the file is named kubectl-get-all it can't get resolved as subcommand kubectl get-all. This works if the file is named kubectl-get_all.
