From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ax25ms: init at unstable-2024-04-28
Date: Wed, 01 May 2024 05:12:35 +0000
Message-ID: <307520.rc1585897430@nixpkgs.nixlore.dev>
In-Reply-To: <307520.rc1585527016@nixpkgs.nixlore.dev>
References: <307520@nixpkgs.nixlore.dev> <307520.rc1585527016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307520#discussion_r1585897430
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ax/ax25ms/package.nix b/pkgs/by-name/ax/ax25ms/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    pkg-config
> +    autoconf
> +    libtool
> +    automake
> +  ];
> +
> +  postInstall = ''
> +    set +e

I'm all for explicitly failing if things change, @MatthewCroughan, yet I'm uncertain how `set +e` is achieving this, please help me understand.

From my understanding the `postInstall` phase iterates over all programs in `$out/bin` and prefixes them with `ax25ms-`. How could one of the paths not exist and this fail if the paths are "queried" and build time? What (obvious thing) am I missing here? I'm genuinely curious 🙂
