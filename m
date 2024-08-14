From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform: improve composability when the other builder defines a phase
Date: Wed, 14 Aug 2024 01:02:02 +0000
Message-ID: <334476.rc1716165543@nixpkgs.nixlore.dev>
In-Reply-To: <334476.patch.153dcf6f47e8@nixpkgs.nixlore.dev>
References: <334476@nixpkgs.nixlore.dev> <334476.patch.153dcf6f47e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334476#discussion_r1716165543
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix
> @@ -1,34 +1,116 @@
> [...]
> +    runHook preInstall
> +
> +    archive="$NIX_BUILD_TOP/packages/$ename-$melpaVersion.el"
> +    if [ ! -f "$archive" ]; then
> +        archive="$NIX_BUILD_TOP/packages/$ename-$melpaVersion.tar"
> +    fi
> +
> +    echo "add the dynamic module to the package tarball because it is needed for compilation"

```suggestion
    # add the dynamic module to the package tarball because it is needed for compilation
```

I can't see a reason to echo this info by default. 
If there is some reason to do this, it should use some logging functionality instead.
