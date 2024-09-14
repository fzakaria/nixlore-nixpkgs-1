From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qemu: fix static build
Date: Sat, 14 Sep 2024 19:47:07 +0000
Message-ID: <333923.rc1759798804@nixpkgs.nixlore.dev>
In-Reply-To: <333923.patch.8115bafc7417@nixpkgs.nixlore.dev>
References: <333923@nixpkgs.nixlore.dev> <333923.patch.8115bafc7417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333923#discussion_r1759798804
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -112,7 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ lib.optionals smartcardSupport [ libcacard ]
>      ++ lib.optionals spiceSupport [ spice-protocol spice ]
>      ++ lib.optionals usbredirSupport [ usbredir ]
> -    ++ lib.optionals stdenv.isLinux [ libcap_ng libcap attr ]
> +    ++ lib.optionals stdenv.isLinux [ libcap_ng libcap attr audit ]

```suggestion
    ++ lib.optionals stdenv.isLinux [ libcap_ng libcap attr ]
    ++ lib.optionals (stdenv.hostPlatform.isStatic && stdenv.isLinux) [ audit ]
```
