From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: add avs2/3 options
Date: Thu, 10 Oct 2024 23:24:38 +0000
Message-ID: <337010.rc1796215043@nixpkgs.nixlore.dev>
In-Reply-To: <337010.patch.3ec64f388b4a@nixpkgs.nixlore.dev>
References: <337010@nixpkgs.nixlore.dev> <337010.patch.3ec64f388b4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337010#discussion_r1796215043
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davs2/package.nix b/pkgs/by-name/da/davs2/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    rev = "refs/tags/${finalAttrs.version}";
> +    hash = "sha256-SUY3arrVsFecMcbpmQP0+4rtcSRfQc6pzxZDcEuMWPU=";
> +  };
> +
> +  preConfigure = ''
> +    ./version.sh
> +    cd build/linux
> +    export AS=nasm

Nit: `env.AS`

Also, I don't think this is cross-friendly, don't we have the prefix infront when cross? Not a blocker though.
