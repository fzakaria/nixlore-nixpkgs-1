From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dwlmsg: init at 0-unstable-YYYY-MM-DD
Date: Sat, 09 Nov 2024 14:04:12 +0000
Message-ID: <354700.rc1835391067@nixpkgs.nixlore.dev>
In-Reply-To: <354700.patch.50998dc7eb66@nixpkgs.nixlore.dev>
References: <354700@nixpkgs.nixlore.dev> <354700.patch.50998dc7eb66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354700#discussion_r1835391067
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwlmsg/README.md b/pkgs/by-name/dw/dwlmsg/README.md
> @@ -0,0 +1,16 @@
> [...]
> +    patches = [ (fetchpatch {
> +        url = "https://codeberg.org/dwl/dwl-patches/raw/commit/d235f0f88ed069eca234da5a544fb1c6e19f1d33/patches/ipc/ipc.patch";
> +        sha256 = "sha256-c5225c483aa6217700d2649dd7f67478e2f5f0b60610cc3d0cc0ebedd8356fdf";
> +      })
> +      ];
> +      }))
> +    ];
> +```

Can we make this a separate package (say, `dwl-ipc-unstable`)? I'm not a huge fan of this (see https://dont-ship.it/) but if it's clearly marked as unstable not recommended for use, it's probably okay-ish, and less bad than shipping another package that depends on something that doesn't exist in nixpkgs.
