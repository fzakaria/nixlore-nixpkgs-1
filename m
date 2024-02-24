From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Sat, 24 Feb 2024 15:18:46 +0000
Message-ID: <288841.rc1501583076@nixpkgs.nixlore.dev>
In-Reply-To: <288841.rc1501437135@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev> <288841.rc1501437135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#discussion_r1501583076
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dlang/builddubpackage/default.nix b/pkgs/build-support/dlang/builddubpackage/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    compiler
> +    removeReferencesTo
> +  ];
> +
> +  postUnpack = ''
> +    # the dependencies need to be placed into a deterministic location, because
> +    # the source file paths are included in the final binaries
> +    export DUB_DEPS="$NIX_BUILD_TOP/.dub-deps"

Can it be set to something other than `/build`? (without changing the drv hash)
