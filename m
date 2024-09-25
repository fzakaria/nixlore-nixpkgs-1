From: "cyyself" <cyyself@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spike: 1.1.0 -> 1.1.0-unstable-2024-09-21
Date: Wed, 25 Sep 2024 08:25:30 +0000
Message-ID: <344380.rc1774792692@nixpkgs.nixlore.dev>
In-Reply-To: <344380.rc1774780307@nixpkgs.nixlore.dev>
References: <344380@nixpkgs.nixlore.dev> <344380.rc1774780307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344380#discussion_r1774792692
X-GitHub-Login: cyyself
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/spike/default.nix b/pkgs/applications/virtualization/spike/default.nix
> @@ -1,30 +1,21 @@
> [...]
> -    })
> -  ];
> -
>    nativeBuildInputs = [ dtc ];
>    enableParallelBuilding = true;
>  
> -  postPatch = ''
> +  patchPhase = ''

At first, I thought if we didn't have any patches, a phase named `postPatch` seemed strange. But for now, I think we should keep the `postPatch` name if someone adds some patches in the future.
