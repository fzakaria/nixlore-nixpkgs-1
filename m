From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: 1.0.0-beta.4 -> 1.0.0
Date: Tue, 10 Dec 2024 08:43:26 +0000
Message-ID: <363649.rc1877600560@nixpkgs.nixlore.dev>
In-Reply-To: <363649.rc1876837537@nixpkgs.nixlore.dev>
References: <363649@nixpkgs.nixlore.dev> <363649.rc1876837537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363649#discussion_r1877600560
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/himalaya/package.nix b/pkgs/by-name/hi/himalaya/package.nix
> @@ -3,65 +3,71 @@
> [...]
> -    "-framework"
> -    "AppKit"
> -  ];
> +  buildNoDefaultFeatures = withDefaultFeatures;
> +  buildFeatures = withFeatures;
> 
>    nativeBuildInputs = [ pkg-config ]
> -    ++ lib.optional (builtins.elem "pgp-gpg" buildFeatures) pkg-config

If I do not mistake, `pkg-config` is also needed by other subcrates (like `ring`), so the previous implementation was incomplete. Better to keep `pkg-config` as default.
