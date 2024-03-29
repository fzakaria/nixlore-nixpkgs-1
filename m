From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add buildDubPackage and dub-to-nix for building dub based packages
Date: Fri, 29 Mar 2024 22:16:21 +0000
Message-ID: <299618.rc1544914590@nixpkgs.nixlore.dev>
In-Reply-To: <299618.rc1544885198@nixpkgs.nixlore.dev>
References: <299618@nixpkgs.nixlore.dev> <299618.rc1544885198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299618#discussion_r1544914590
X-GitHub-Login: TomaSajt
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

I like this idea. Essentially, it would just be a better `dub.selections.json`. Time to do some more `jq` magic. (Or just echo)
