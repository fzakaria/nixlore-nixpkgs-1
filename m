From: "dko1905" <dko1905@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-xtensa-lx106-embedded-8: init
Date: Sat, 25 Jan 2025 03:08:56 +0000
Message-ID: <375185.rc1929445500@nixpkgs.nixlore.dev>
In-Reply-To: <375185.rc1924298901@nixpkgs.nixlore.dev>
References: <375185@nixpkgs.nixlore.dev> <375185.rc1924298901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375185#discussion_r1929445500
X-GitHub-Login: dko1905
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcc-xtensa-lx106-embedded-8/package.nix b/pkgs/by-name/gc/gcc-xtensa-lx106-embedded-8/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      mit
> +    ];
> +    platforms = [
> +      "x86_64-linux"
> +      "x86_64-darwin"
> +      "i686-linux"
> +    ];
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];

I've looked into it, and it is not very clear, which sources were used to build the compiler.

Espressif has a gcc repo, but it doesn't seem to have a tag or branch for the gcc8 compiler shipped with the ESP8266. Using their binary is the industry standard, so I don't see any issues with using it.
