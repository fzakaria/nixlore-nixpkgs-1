From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tabby-terminal: init at 1.0.223
Date: Wed, 25 Dec 2024 20:39:04 +0000
Message-ID: <368048.rc1897471306@nixpkgs.nixlore.dev>
In-Reply-To: <368048.r2522659028@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev> <368048.r2522659028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048#discussion_r1897471306
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/fix-app-version.patch b/pkgs/by-name/ta/tabby-terminal/fix-app-version.patch
> @@ -0,0 +1,13 @@
> +diff --git a/app/package.json b/app/package.json

Honestly instead of patching package.json, I'd either just `substituteInPlace` or use `jq` to achieve a more elegant fix

```
substituteInPlace app/package.json \
  --replace-fail "1.0.0-alpha.1" "${version}"

# or this (needs jq & moreutils)
jq '.version = "${version}"' app/package.json | sponge app/package.json
```
