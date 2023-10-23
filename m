From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: ASM/AES-NI/SP Math support; easier variant override
Date: Mon, 23 Oct 2023 22:01:23 +0000
Message-ID: <262594.rc1369307712@nixpkgs.nixlore.dev>
In-Reply-To: <262594.patch.3d808c4aa3e7@nixpkgs.nixlore.dev>
References: <262594@nixpkgs.nixlore.dev> <262594.patch.3d808c4aa3e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262594#discussion_r1369307712
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
> @@ -5,37 +5,63 @@
>  , autoreconfHook
>  , util-linux
>  , openssl
> +# The primary --enable-XXX variant. 'all' enables most features, but causes build-errors for some software,
> +# requiring to build a special variant for that software. Example: 'haproxy'
> +, variant ? "all"
> +, extraConfigureFlags ? []
> +, enableLto ? true

Looks like you'll have to disable this for darwin x86_64. configure fails even the simple compiler check with it.
