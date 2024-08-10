From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] turbo: 1.13.2 -> 2.0.11; modernize; adopt
Date: Sat, 10 Aug 2024 02:50:10 +0000
Message-ID: <328295.rc1712504771@nixpkgs.nixlore.dev>
In-Reply-To: <328295.rc1703181184@nixpkgs.nixlore.dev>
References: <328295@nixpkgs.nixlore.dev> <328295.rc1703181184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328295#discussion_r1712504771
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turbo-unwrapped/package.nix b/pkgs/by-name/tu/turbo-unwrapped/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +      capnproto
> +      extra-cmake-modules
> +      pkg-config
> +      protobuf
> +    ]
> +    # https://github.com/vercel/turbo/blob/ea740706e0592b3906ab34c7cfa1768daafc2a84/CONTRIBUTING.md#linux-dependencies
> +    ++ lib.optional stdenv.isLinux lld
> +    ++ lib.optional stdenv.hostPlatform.isElf autoPatchelfHook;

It's used to `dlopen()` zlib. Added the comment
