From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: 1.0.0-beta.4 -> 1.0.0
Date: Mon, 09 Dec 2024 22:14:16 +0000
Message-ID: <363649.rc1876837537@nixpkgs.nixlore.dev>
In-Reply-To: <363649.patch.12683c7c0606@nixpkgs.nixlore.dev>
References: <363649@nixpkgs.nixlore.dev> <363649.patch.12683c7c0606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363649#discussion_r1876837537
X-GitHub-Login: getchoo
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

It'd be probably be better to remove `pkg-config` from the first list here, as it doesn't seem to be required unless `"pgp-gpg"` or `"notmuch"` are set as build features
