From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrefine: init at 3.7.7
Date: Sat, 03 Feb 2024 14:01:02 +0000
Message-ID: <265959.rc1477069317@nixpkgs.nixlore.dev>
In-Reply-To: <265959.rc1477064383@nixpkgs.nixlore.dev>
References: <265959@nixpkgs.nixlore.dev> <265959.rc1477064383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265959#discussion_r1477069317
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openrefine/update.sh b/pkgs/applications/science/misc/openrefine/update.sh
> @@ -0,0 +1,20 @@
> [...]
> +MVNHASH_OLD=$(nix-instantiate --eval . -A "${UPDATE_NIX_ATTR_PATH}.mvnHash" | tr -d '"')
> +MVNHASH_OLD_ESCAPED=$(echo "${MVNHASH_OLD}" | sed -re 's|[+]|\\&|g')
> +FAKEHASH=$(nix-instantiate --eval . -A "lib.fakeHash" | tr -d '"')
> +FAKEHASH_ESCAPED=$(echo "${FAKEHASH}" | sed -re 's|[+]|\\&|g')
> +
> +sed -E -i "s|${MVNHASH_OLD_ESCAPED}|${FAKEHASH}|g" "${FILE}"
> +
> +MVNHASH_NEW="$(nix-build . -A "${UPDATE_NIX_ATTR_PATH}" 2>&1 | tail -n10 | grep 'got:' | cut -d: -f2- | xargs echo || true)"

Huh, indeed:
```
$ git ls-files '**/update.sh' | wc -l
208

$ git grep 'got:' | wc -l
54
```
So approximately one out of every four update scripts uses that. I guess the others (mostly findable by `git grep -L 'got:' '**/update.sh'`) only need hashes determinable by `nix-prefetch-url` or rely on `update-source-version` (which *also* [uses that grep-for-`got:` approach](https://github.com/NixOS/nixpkgs/blob/88e3ac79cb08011d02518df0bd29b0ad8ed5372c/pkgs/common-updater/scripts/update-source-version#L242), at least for some cases.)
