From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 21:13:00 +0000
Message-ID: <346043.rc1786850462@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786135966@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786135966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786850462
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/fetch-sdk.nix b/pkgs/by-name/ap/apple-sdk/common/fetch-sdk.nix
> @@ -0,0 +1,42 @@
> [...]
> +    cpio
> +    pbzx
> +  ];
> +
> +  postFetch = ''
> +    renamed=$(mktemp -d)/sdk.xar
> +    mv "$downloadedFile" "$renamed"
> +    pbzx "$renamed" | cpio -idm

It’s handled in the bootstrap. The `xar` used by pbzx is `xarMinimal`. As a native build input, that should be okay with cross-compilation.
