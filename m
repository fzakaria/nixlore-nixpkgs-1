From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snx-rs: 2.2.3 -> 2.9.0
Date: Mon, 27 Jan 2025 06:19:40 +0000
Message-ID: <376344.rc1930029119@nixpkgs.nixlore.dev>
In-Reply-To: <376344.patch.b40e6078bfe7@nixpkgs.nixlore.dev>
References: <376344@nixpkgs.nixlore.dev> <376344.patch.b40e6078bfe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376344#discussion_r1930029119
X-GitHub-Login: Adda0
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

```suggestion
      --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
```
Maybe use `replace-fail` to warn us when something goes awry?
