From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Mon, 08 Apr 2024 04:07:20 +0000
Message-ID: <288644.rc1555198804@nixpkgs.nixlore.dev>
In-Reply-To: <288644.rc1555085550@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev> <288644.rc1555085550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1555198804
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zluda/package.nix b/pkgs/by-name/zl/zluda/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +      --replace-fail 'vergen(Config::default())' 'Some(())'
> +  '';
> +  env.VERGEN_GIT_SHA = "1b9ba2b2333746c5e2b05a2bf24fa6ec3828dcdf-nix";
> +
> +  preInstall = ''
> +    mkdir -p $out/lib/
> +    find target/release/ -maxdepth 1 -type l -name '*.so*' -exec \
> +      cp --recursive --no-clobber --target-directory=$out/lib/ {} +

* `buildRustPackage` doesn't install these automatically because they're created by an upstream script that doesn't respect cargo's environment variables correctly. (The script places them into `target/release` instead of `target/$ARCH/release`.)
* I think `--recursive` is necessary here to correctly copy the symlinks instead of turning them into files. But my memory is hazy.
