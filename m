From: "Shavyn" <Shavyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snx-rs: 2.2.3 -> 2.9.0
Date: Tue, 28 Jan 2025 14:15:12 +0000
Message-ID: <376344.rc1932246922@nixpkgs.nixlore.dev>
In-Reply-To: <376344.rc1930029119@nixpkgs.nixlore.dev>
References: <376344@nixpkgs.nixlore.dev> <376344.rc1930029119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376344#discussion_r1932246922
X-GitHub-Login: Shavyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snx-rs/package.nix b/pkgs/by-name/sn/snx-rs/package.nix
> @@ -1,51 +1,74 @@
> [...]
>      libsoup_3
> +    openssl
>      webkitgtk_4_1
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
> +      --replace "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"

Resolving as this has been added in latest commit.
