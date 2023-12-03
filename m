From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.emacspy: init at unstable-2023-03-04
Date: Sun, 03 Dec 2023 01:03:04 +0000
Message-ID: <270061.rc1412902844@nixpkgs.nixlore.dev>
In-Reply-To: <270061.rc1412019781@nixpkgs.nixlore.dev>
References: <270061@nixpkgs.nixlore.dev> <270061.rc1412019781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270061#discussion_r1412902844
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacspy/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacspy/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +      url = "https://github.com/zielmicha/emacspy/commit/087049f49d95cba5252acf2bcf893f153123c8b5.patch";
> +      hash = "sha256-5Vwmwqm/MELym87Cc7XR+ff8qW97jgM+CUVWTrQ3OfQ=";
> +    })
> +  ];
> +
> +  preBuild = ''
> +    rm emacs-module.h
> +    substituteInPlace Makefile --replace gcc cc --replace python3 python3-embed

I think the way to embed Python in applications changed since Python 3.8 https://bugs.python.org/issue36721
