From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poco: add checkPhase
Date: Wed, 07 May 2025 16:02:38 +0000
Message-ID: <390150.rc2077991931@nixpkgs.nixlore.dev>
In-Reply-To: <390150.patch.2a8e772fb192@nixpkgs.nixlore.dev>
References: <390150@nixpkgs.nixlore.dev> <390150.patch.2a8e772fb192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390150#discussion_r2077991931
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poco/package.nix b/pkgs/by-name/po/poco/package.nix
> @@ -54,20 +54,45 @@ stdenv.mkDerivation rec {
> [...]
> +    ]
> +    ++ lib.optional stdenv.hostPlatform.isDarwin ./disable-broken-tests-darwin.patch
> +    ++ lib.optional stdenv.hostPlatform.isLinux ./disable-broken-tests-linux.patch;
> +
> +  doCheck = true;
> +  preCheck = ''
> +    # workaround for some tests trying to write to /homeless-shelter
> +    export HOME=$(mktemp -d)

Remove this and use `writableTmpDirAsHomeHook`
