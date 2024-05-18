From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] collision: fix build, update
Date: Sat, 18 May 2024 13:33:18 +0000
Message-ID: <312290.rc1605790967@nixpkgs.nixlore.dev>
In-Reply-To: <312290.rc1604454930@nixpkgs.nixlore.dev>
References: <312290@nixpkgs.nixlore.dev> <312290.rc1604454930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312290#discussion_r1605790967
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
> @@ -10,18 +10,39 @@
> [...]
> -    hash = "sha256-Qxe4ILDdfYfxu95EvKRTvkAOgDIZDiLymBlZouBWn0M=";
> +    hash = "sha256-Bo/u0UYM/N7tLqdCs2OU5pdj2s9LXPooSR1PCGk9dSc=";
>    };
> -  patches = [ ./make.patch ];
> +
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace-fail './bin/gi-crystal || $(CRYSTAL_LOCATION)shards install && ./bin/gi-crystal' gi-crystal \

Done
