From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] githooks: init at 3.0.1
Date: Sun, 05 May 2024 17:15:44 +0000
Message-ID: <306125.rc1590365144@nixpkgs.nixlore.dev>
In-Reply-To: <306125.rc1589255387@nixpkgs.nixlore.dev>
References: <306125@nixpkgs.nixlore.dev> <306125.rc1589255387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306125#discussion_r1590365144
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/githooks/package.nix b/pkgs/by-name/gi/githooks/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  postConfigure = ''
> +    GH_BUILD_VERSION="${version}" \
> +      GH_BUILD_TAG="v${version}" \
> +      go generate -mod=vendor ./...
> +  '';
> +
> +  postInstall = ''
> +    install -Dm755 $out/bin/cli $out/bin/githooks-cli

Ou, ups. right! thanks, stupid mistake.
