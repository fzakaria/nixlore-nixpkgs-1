From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add buildDubPackage and dub-to-nix for building dub based packages
Date: Fri, 29 Mar 2024 21:26:28 +0000
Message-ID: <299618.rc1544885198@nixpkgs.nixlore.dev>
In-Reply-To: <299618.r1969615581@nixpkgs.nixlore.dev>
References: <299618@nixpkgs.nixlore.dev> <299618.r1969615581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299618#discussion_r1544885198
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dlang/dub-to-nix/dub-to-nix.sh b/pkgs/build-support/dlang/dub-to-nix/dub-to-nix.sh
> @@ -0,0 +1,43 @@
> [...]
> +        echo "You can resolve it by manually changing the required version to a fixed one inside \`dub.selections.json\`" >&2
> +        echo "When packaging, you might need to create a patch for \`dub.sdl\` or \`dub.json\` to accept the changed version" >&2
> +        exit 1
> +    fi
> +done
> +
> +echo "{ makeDubDep }:"
> +echo "["

current approach is fine but maybe it's less fragile to output a json file with just data (pname, version, sha256), and then move the logic in buildDubPackage to:
-  load the json with builtins.fromJSON and builtins.readFile
- map makeDubDep on it

also consider running shellcheck on this script
