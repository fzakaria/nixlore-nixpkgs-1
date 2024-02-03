From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrefine: init at 3.7.7
Date: Sat, 03 Feb 2024 13:17:57 +0000
Message-ID: <265959.rc1477064124@nixpkgs.nixlore.dev>
In-Reply-To: <265959.patch.272f7bb1f4d0@nixpkgs.nixlore.dev>
References: <265959@nixpkgs.nixlore.dev> <265959.patch.272f7bb1f4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265959#discussion_r1477064124
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openrefine/update.sh b/pkgs/applications/science/misc/openrefine/update.sh
> @@ -0,0 +1,20 @@
> [...]
> +FAKEHASH=$(nix-instantiate --eval . -A "lib.fakeHash" | tr -d '"')
> +FAKEHASH_ESCAPED=$(echo "${FAKEHASH}" | sed -re 's|[+]|\\&|g')
> +
> +sed -E -i "s|${MVNHASH_OLD_ESCAPED}|${FAKEHASH}|g" "${FILE}"
> +
> +MVNHASH_NEW="$(nix-build . -A "${UPDATE_NIX_ATTR_PATH}" 2>&1 | tail -n10 | grep 'got:' | cut -d: -f2- | xargs echo || true)"
> +
> +sed -E -i "s|${FAKEHASH_ESCAPED}|${MVNHASH_NEW}|g" "${FILE}"

Where can I read up about best practices for update scripts?
