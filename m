From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: ASM/AES-NI/SP Math support; easier variant override
Date: Sun, 22 Oct 2023 20:41:21 +0000
Message-ID: <262594.rc1367966591@nixpkgs.nixlore.dev>
In-Reply-To: <262594.rc1367928920@nixpkgs.nixlore.dev>
References: <262594@nixpkgs.nixlore.dev> <262594.rc1367928920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262594#discussion_r1367966591
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
> @@ -6,73 +6,119 @@
> [...]
> +    , variant
> +    , defaultFlags ? true
> +    , enableOddCrypto ? false
> +    , extraOptions ? [ ]
> +    , extraFlags ? [ ]
> +    , enableLto ? true
> +    , extraCFLAGS ? ""
> +    , extraLDFLAGS ? ""

How would I remove flags like `--enable-writedup` or `--enable-pkcs11` without respecifying all the the other flags, having my overridden package fail every time extra options are added to the base derivation or having a (useless) derivation with none of the conflicting options?
