From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packetry: init at 0.4.0
Date: Sun, 27 Oct 2024 23:06:06 +0000
Message-ID: <351392.rc1818202898@nixpkgs.nixlore.dev>
In-Reply-To: <351392.rc1818195263@nixpkgs.nixlore.dev>
References: <351392@nixpkgs.nixlore.dev> <351392.rc1818195263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351392#discussion_r1818202898
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packetry/package.nix b/pkgs/by-name/pa/packetry/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +      pango
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk_11_0.frameworks.AppKit
> +    ];
> +
> +  # Tests need a display to run
> +  doCheck = false;

:+1: Usually one of `versionCheckHook` or `testers.testVersion` is desired to ensure the resulting binary works.
