From: "soopyc" <soopyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Sun, 10 Nov 2024 06:01:11 +0000
Message-ID: <350645.rc1835594015@nixpkgs.nixlore.dev>
In-Reply-To: <350645.patch.6d0241ebb0d9@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev> <350645.patch.6d0241ebb0d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#discussion_r1835594015
X-GitHub-Login: soopyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pds/package.nix b/pkgs/by-name/pd/pds/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +  # Required for `sharp` NPM dependency
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ vips ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    cat <<EOF >> pds.sh

consider using `makeWrapper`:
```
makeWrapper "${lib.getExe nodejs}" "$out/bin/pds" \
  --add-flags "$out/lib/pds/index.js" \
  --set-default NODE_ENV production
```
