From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Fri, 10 Jan 2025 04:43:19 +0000
Message-ID: <331011.rc1909822279@nixpkgs.nixlore.dev>
In-Reply-To: <331011.rc1909673319@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.rc1909673319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1909822279
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/cc.nix b/pkgs/development/compilers/zig/cc.nix
> @@ -1,42 +1,38 @@
> [...]
> +    inherit zig;
> +  }
> +  ''
> +    mkdir -p $out/bin
> +    for tool in cc c++ ld.lld; do
> +      makeWrapper "$zig/bin/zig" "$out/bin/${targetPrefix}$tool" \
> +        --add-flags "$tool" \
> +        --run "export ZIG_GLOBAL_CACHE_DIR=\$(mktemp -d)"

Done
