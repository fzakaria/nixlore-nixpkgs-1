From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] githooks: init at 3.0.1
Date: Fri, 03 May 2024 14:05:37 +0000
Message-ID: <306125.rc1589255387@nixpkgs.nixlore.dev>
In-Reply-To: <306125.patch.3cbfe5c47b18@nixpkgs.nixlore.dev>
References: <306125@nixpkgs.nixlore.dev> <306125.patch.3cbfe5c47b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306125#discussion_r1589255387
X-GitHub-Login: Aleksanaa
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

This is equal to `cp`. I guess we don't want to have two executables for the same command, so we need `mv`?
