From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add buildDubPackage and dub-to-nix for building dub based packages
Date: Fri, 29 Mar 2024 21:17:27 +0000
Message-ID: <299618.rc1544879525@nixpkgs.nixlore.dev>
In-Reply-To: <299618.r1969615581@nixpkgs.nixlore.dev>
References: <299618@nixpkgs.nixlore.dev> <299618.r1969615581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299618#discussion_r1544879525
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dlang/dub-to-nix/dub-to-nix.sh b/pkgs/build-support/dlang/dub-to-nix/dub-to-nix.sh
> @@ -0,0 +1,43 @@
> +tmp=$(realpath "$(mktemp -td dub-to-nix.XXXXXX)")
> +trap 'rm -r "$tmp"' EXIT
> +
> +if [ ! -f dub.selections.json ]; then
> +    echo "The file \`dub.selections.json\` does not exist" >&2

```suggestion
    echo "The file \`dub.selections.json\` does not exist in the current working directory" >&2
```
