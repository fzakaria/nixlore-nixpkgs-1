From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] choose-gui: init 1.3.1
Date: Fri, 28 Jun 2024 16:22:15 +0000
Message-ID: <288931.rc1658985938@nixpkgs.nixlore.dev>
In-Reply-To: <288931.rc1658968117@nixpkgs.nixlore.dev>
References: <288931@nixpkgs.nixlore.dev> <288931.rc1658968117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288931#discussion_r1658985938
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/choose-gui/package.nix b/pkgs/by-name/ch/choose-gui/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    coreutils
> +    darwin.apple_sdk.frameworks.Cocoa
> +  ];
> +
> +  buildPhase = let
> +    myArch = if stdenv.hostPlatform.isx86_64 then
> +    "x86_64" else "arm64";
> +  in ''

This is good feedback, although, MacOS doesn't support anything outside of x86_64+ARM64 currently. So, if an alternative arch is encountered, someone's running MacOS+Nix on a (currently) impossible hardware configuration. :smile: (Makes me curious if anyone's doing this, though, now that I think about it)

Still, though, it seems like a good idea to include, so I've added this.

One question with this: since it's impossible to run modern Nix+MacOS on anything outside of 64 bit ARM64 or x86, is there any way for me to actually test `else throw "unsupported arch"`? I.E. could I somehow override `stdenv.hostPlatform`?
