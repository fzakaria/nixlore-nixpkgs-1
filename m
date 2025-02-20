From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Thu, 20 Feb 2025 16:41:45 +0000
Message-ID: <351647.rc1963967429@nixpkgs.nixlore.dev>
In-Reply-To: <351647.rc1963867651@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev> <351647.rc1963867651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#discussion_r1963967429
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xppen/generic.nix b/pkgs/applications/misc/xppen/generic.nix
> @@ -0,0 +1,68 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    rm -r App/usr/lib/pentablet/{lib,platforms,PenTablet.sh}
> +    mkdir -p $out/{bin,usr}
> +    cp -r App/lib $out/lib
> +    cp -r App/usr/share $out/share
> +    cp -r App/usr/lib $out/usr/lib

Unfortunately due to [this hack](https://github.com/NixOS/nixpkgs/pull/351647#discussion_r1963905696) this needs to stay. On another note, 2 lines above this we already copied another lib to `$out/lib`.
