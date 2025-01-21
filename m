From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-xtensa-lx106-embedded-8: init
Date: Tue, 21 Jan 2025 20:01:48 +0000
Message-ID: <375185.rc1924297977@nixpkgs.nixlore.dev>
In-Reply-To: <375185.patch.7be605ae84b3@nixpkgs.nixlore.dev>
References: <375185@nixpkgs.nixlore.dev> <375185.patch.7be605ae84b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375185#discussion_r1924297977
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcc-xtensa-lx106-embedded-8/package.nix b/pkgs/by-name/gc/gcc-xtensa-lx106-embedded-8/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +        x86_64-linux = "sha256-ChgEteIjHG24tyr2vCoPmltplM+6KZVtQSZREJ8T/n4=";
> +        x86_64-darwin = "sha256-eCPF/fPOorWIzwxb2WJ3SrYKMLjZwZrgBWoO82l1N9s=";
> +        i686-linux = "sha256-yNzn6OtYwf304DunTrgJToA6C1uK1qnVcSFvYOtyyzY=";
> +      }
> +        .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +  };
> +
> +  phases = [ "unpackPhase" "installPhase" ];

```suggestion
```
Explicit use of the `phases` is deprecated. Instead disable individual phases with `dontFoo`, e.g. `dontInstall = true;`
