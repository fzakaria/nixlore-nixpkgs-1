From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.primp: 0.6.5 -> 0.12.0
Date: Wed, 09 Jul 2025 22:41:48 +0000
Message-ID: <379881.rc2196127322@nixpkgs.nixlore.dev>
In-Reply-To: <379881.patch.3d4b776702ad@nixpkgs.nixlore.dev>
References: <379881@nixpkgs.nixlore.dev> <379881.patch.3d4b776702ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379881#discussion_r2196127322
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/primp/default.nix b/pkgs/development/python-modules/primp/default.nix
> @@ -12,33 +12,71 @@
> [...]
> +      # A patch required to build boringssl compatible with `boring-sys2`.
> +      # See https://github.com/0x676e67/boring2/blob/1a0f1cd24e728aac100df68027c820f858199224/boring-sys/build/main.rs#L486-L489
> +      (fetchpatch {
> +        name = "boringssl-44b3df6f03d85c901767250329c571db405122d5.patch";
> +        url = "https://raw.githubusercontent.com/0x676e67/boring2/4edbff8cade24d5d83cc372c4502b59c5192b5a1/boring-sys/patches/boringssl-44b3df6f03d85c901767250329c571db405122d5.patch";
> +        hash = "sha256-lM+2lLvfDHnxLl+OgZ6R8Y4Z6JfA9AiDqboT1mbxmao=";
> +      })
> +    ];

Why are we pulling a two-year-old boringssl version?
Who monitors it for required security patches?

Guys, that's not cool.
