From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] python3Packages.plaso: init at 20240308
Date: Mon, 29 Apr 2024 13:21:41 +0000
Message-ID: <307751.rc1583081631@nixpkgs.nixlore.dev>
In-Reply-To: <307751.patch.6e292e54b7da@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev> <307751.patch.6e292e54b7da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751#discussion_r1583081631
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dfvfs/default.nix b/pkgs/development/python-modules/dfvfs/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +    pyyaml
> +  ];
> +
> +  disabled = pythonOlder "3.8";
> +
> +  # This is required only as the build process incorrectly assumes xattr
> +  # is not installed, despite it being included in dependencies.
> +  patches = [ ./no-xattr-dependency.patch ];

Could you please use `pythonRelaxDepsHook` instead?
