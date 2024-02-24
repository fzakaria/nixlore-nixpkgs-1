From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Sat, 24 Feb 2024 12:17:59 +0000
Message-ID: <288841.rc1501437135@nixpkgs.nixlore.dev>
In-Reply-To: <288841@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#discussion_r1501437135
X-GitHub-Login: Atemu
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

I don't think NIX_BUILD_TOP is deterministic. Doing it this way is still better than nothing though.
