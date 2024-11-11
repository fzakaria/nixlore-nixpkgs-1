From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm-sequoia: init at 1.7.0
Date: Mon, 11 Nov 2024 18:44:32 +0000
Message-ID: <354645.rc1837069926@nixpkgs.nixlore.dev>
In-Reply-To: <354645.rc1836729289@nixpkgs.nixlore.dev>
References: <354645@nixpkgs.nixlore.dev> <354645.rc1836729289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354645#discussion_r1837069926
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpm-sequoia/package.nix b/pkgs/by-name/rp/rpm-sequoia/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +        # fixup pkgsLLVM.rpm-sequoia
> +        (runCommand "objdump" { } ''
> +          mkdir -p $out/bin
> +          ln -s ${stdenv.cc.bintools}/bin/${stdenv.cc.bintools.targetPrefix}objdump $out/bin/objdump
> +        '')
> +      ];
> +
> +  propagatedBuildInputs = [ nettle ];

Ah, yeah, our handling of `Requires.private` is weird right now.
