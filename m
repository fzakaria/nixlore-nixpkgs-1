From: "Midar" <Midar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] objfw: add passthru test
Date: Mon, 23 Dec 2024 15:07:31 +0000
Message-ID: <366484.rc1895850944@nixpkgs.nixlore.dev>
In-Reply-To: <366484.patch.8b08f6a1022f@nixpkgs.nixlore.dev>
References: <366484@nixpkgs.nixlore.dev> <366484.patch.8b08f6a1022f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366484#discussion_r1895850944
X-GitHub-Login: Midar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
> @@ -30,6 +32,47 @@ clangStdenv.mkDerivation (finalAttrs: {
> [...]
> +          return 0;
> +        }
> +      '';
> +
> +      buildPhase = ''
> +        runHook preBuild
> +        clang -o testbinary \
> +              -x objective-c -Xclang \

You should get these from `objfw-config`
