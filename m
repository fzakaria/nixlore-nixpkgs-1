From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] font-{alias,util}, gccmakedep, libp{ciacces,threadstub}s: refactor and migrate to pkgs/by-name from xorg namespace
Date: Fri, 11 Apr 2025 11:50:29 +0000
Message-ID: <369520.rc2039395999@nixpkgs.nixlore.dev>
In-Reply-To: <369520.rc2039033264@nixpkgs.nixlore.dev>
References: <369520@nixpkgs.nixlore.dev> <369520.rc2039033264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369520#discussion_r2039395999
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpciaccess/package.nix b/pkgs/by-name/li/libpciaccess/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    hash = "sha256-SvQ0RLOK21VF0O0cLORtlgjMR7McI4f8UYFlZ2Wm+nY=";
> +  };
> +
> +  # not sure if needed
> +  hardeningDisable = [
> +    "bindnow"
> +    "relro"
> +  ];

Yes all xorg packages have hardeningDisable = ["bindnow" "relro"].
something about dynamic shared object loading

from the [nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#relro):
> This flag can break dynamic shared object loading. For instance, the module systems of Xorg and PHP are incompatible with this flag.

i don't know how to test if it is actually needed for each package
