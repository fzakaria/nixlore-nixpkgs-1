From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] setuptools-rust-hook: Use correct python for cross
Date: Mon, 23 Oct 2023 12:00:04 +0000
Message-ID: <262123.c1775036997@nixpkgs.nixlore.dev>
In-Reply-To: <262123@nixpkgs.nixlore.dev>
References: <262123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262123#issuecomment-1775036997
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `declare -x PYO3_PYTHON="/nix/store/pzlcmpd2fjc401cjsfx3b424mdl5w86b-python3-armv7l-unknown-linux-gnueabihf-3.11.5/bin/python3.11"` should be the build python I think
> 
> ```
> nix-repl> p = lib.elemAt pkgsCross.aarch64-multiplatform.__splicedPackages.python3.pkgs.cryptography.nativeBuildInputs 10
> nix-repl> p.stdenv.hostPlatform.system
> "aarch64-linux"
> ```
> 
> @kjeremy do you have binfmt enabled?
> 
> `python.pythonForBuild.pkgs.setuptoolsRustBuildHook` would make hostPlatform correct, but then the vars aren't for the target
> 
> ```
> declare -x PYO3_CROSS_INCLUDE_DIR="/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/include/python3.11"
> declare -x PYO3_CROSS_LIB_DIR="/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/lib/python3.11"
> declare -x PYO3_PYTHON="/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/bin/python3.11"
> ```

@Artturin 
Yes I have binfmt enabled.
