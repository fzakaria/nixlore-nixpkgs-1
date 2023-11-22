From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awk-language-server: init at 0.10.6
Date: Wed, 22 Nov 2023 13:49:31 +0000
Message-ID: <269164.rc1402080675@nixpkgs.nixlore.dev>
In-Reply-To: <269164@nixpkgs.nixlore.dev>
References: <269164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269164#discussion_r1402080675
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/awk-language-server/default.nix b/pkgs/development/tools/language-servers/awk-language-server/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    hash = "sha256-FsefVCDqySr3igdcjxcJIlf2Hr0lVT/BVR9bvxDySTQ=";
> +    sparseCheckout = [ "server" ];
> +    postFetch = ''
> +      # combine both yarn lock files
> +      tail -n+4 $out/server/yarn.lock >> $out/yarn.lock
> +
> +      # recontextualize server/package.json to be one folder up
> +      sed -i 's/\.\//.\/server\//' $out/server/package.json

```suggestion
      sed -i 's|\./|./server/|' $out/server/package.json
```
use another separator for readability
