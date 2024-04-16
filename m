From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] meshlab: 2022.02 -> 2023.12
Date: Tue, 16 Apr 2024 17:46:55 +0000
Message-ID: <299049.rc1567742038@nixpkgs.nixlore.dev>
In-Reply-To: <299049.patch.835c1cbf1084@nixpkgs.nixlore.dev>
References: <299049@nixpkgs.nixlore.dev> <299049.patch.835c1cbf1084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299049#discussion_r1567742038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corto/package.nix b/pkgs/by-name/co/corto/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  # ref. https://github.com/cnr-isti-vclab/corto/pull/44
> +  postPatch = ''
> +    sed -e '1i #include <cstdint>' -i include/corto/tunstall.h
> +    sed -e '1i #include <cstdint>' -i src/meshloader.h
> +  '';

We should rather patch this. sed is not that reliable. Also postPatch should come directly after src, before nativeBuildInputs
