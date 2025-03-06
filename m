From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statping-ng: init at 0.92.0
Date: Thu, 06 Mar 2025 18:07:14 +0000
Message-ID: <371906.rc1983835299@nixpkgs.nixlore.dev>
In-Reply-To: <371906.patch.24c2ce0e33ce@nixpkgs.nixlore.dev>
References: <371906@nixpkgs.nixlore.dev> <371906.patch.24c2ce0e33ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371906#discussion_r1983835299
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/statping-ng/package.nix b/pkgs/by-name/st/statping-ng/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +    NODE_OPTIONS=--openssl-legacy-provider NODE_ENV=production webpack --mode production
> +    cd ..
> +    cp -r frontend/dist source
> +    cp -r frontend/src/assets/scss source/dist
> +    cp -r frontend/public/robots.txt source/dist
> +    cd source && rice embed-go && cd -
> +    go build -a -ldflags "-s -w -X main.VERSION=${version}" -o statping-ng --tags "netgo osusergo" ./cmd
> +  '';

```suggestion
  '';

```
