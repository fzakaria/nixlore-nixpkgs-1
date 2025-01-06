From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Mon, 06 Jan 2025 20:57:24 +0000
Message-ID: <369283.rc1904630313@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1903352133@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1903352133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1904630313
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/typst-packages/cetz.nix b/pkgs/development/typst-packages/cetz.nix
> @@ -0,0 +1,47 @@
> [...]
> +  buildPhase = ''
> +    export BUILD_DIR=$(mktemp -d)
> +    just install $BUILD_DIR
> +  '';
> +
> +  preInstall = ''
> +    rm -rf *
> +    cp -r $BUILD_DIR/cetz/0.2.2/* .

Looking at <https://github.com/cetz-package/common/blob/26359dfa24a9a24b71d38e9bb856b670e71a9118/scripts/package#L84-L84> and <https://github.com/typst/packages?tab=readme-ov-file#local-packages>, maybe just use
```
installPhase = ''
  runHook preInstall

  just install "$out/share/typst/packages/local/"

  runHook postInstall
'';
```
I do not see much of a point in `buildTypstPackage` in the first place.
