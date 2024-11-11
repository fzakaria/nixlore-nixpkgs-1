From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm-sequoia: init at 1.7.0
Date: Mon, 11 Nov 2024 14:09:22 +0000
Message-ID: <354645.rc1836728939@nixpkgs.nixlore.dev>
In-Reply-To: <354645.patch.a2d3ae028622@nixpkgs.nixlore.dev>
References: <354645@nixpkgs.nixlore.dev> <354645.patch.a2d3ae028622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354645#discussion_r1836728939
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpm-sequoia/package.nix b/pkgs/by-name/rp/rpm-sequoia/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +      [
> +        # Tests will try to shell out to objdump to check the exported symbols
> +        # fixup pkgsLLVM.rpm-sequoia
> +        (runCommand "objdump" { } ''
> +          mkdir -p $out/bin
> +          ln -s ${stdenv.cc.bintools}/bin/${stdenv.cc.bintools.targetPrefix}objdump $out/bin/objdump
> +        '')
> +      ];

I think it would be more elegant to patch this to use `$OBJDUMP` if possible, but if not, could we (a) unconditionally use this to reduce divergence between cross and not‐cross and (b) perhaps move it to `nativeCheckInputs`?
