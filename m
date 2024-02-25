From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pingvin-share: init at 0.29.0
Date: Sun, 25 Feb 2024 17:47:06 +0000
Message-ID: <287565.rc1501866599@nixpkgs.nixlore.dev>
In-Reply-To: <287565.patch.712a04c693f2@nixpkgs.nixlore.dev>
References: <287565@nixpkgs.nixlore.dev> <287565.patch.712a04c693f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287565#discussion_r1501866599
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pingvin-share/backend.nix b/pkgs/servers/pingvin-share/backend.nix
> @@ -0,0 +1,50 @@
> [...]
> +buildNpmPackage {
> +  pname = "pingvin-share-backend";
> +  inherit version;
> +
> +  src = "${src}/backend";
> +
> +  postPatch = ''
> +    cp ${./backend-package-lock.json} package-lock.json

Why is this necessary? I've been running my own package of pingvin-share successfully without a custom lock file. It's preferred to avoid checking in lock files because they bloat nixpkgs.
