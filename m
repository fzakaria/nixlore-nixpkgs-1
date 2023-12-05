From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Advanced Copy (advcpmv)
Date: Tue, 05 Dec 2023 16:57:55 +0000
Message-ID: <271508.c1841229222@nixpkgs.nixlore.dev>
In-Reply-To: <271508@nixpkgs.nixlore.dev>
References: <271508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271508#issuecomment-1841229222
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I am so new to Nix and NixOS (2 weeks usage), I don't even know it would mess things up.
I don't know much about `overrideAttrs`, isn't it just permanently modify `cp` and `mv` in place?
I have learned something about writing a derivation this week, and here is the .nix file I am using and work just fine for me:
```nix
with import <nixpkgs> {}; # bring all of Nixpkgs into scope

stdenv.mkDerivation rec {
	name = "advcpmv-${version}";
	version = "0.9";
	commit = "a1f8b505e691737db2f7f2b96275802c45f65c59";
	ADVCPMV_VERSION = "${version}";
	CORE_UTILS_VERSION = "9.4" ;
	src = builtins.fetchTarball {
		url = "http://ftp.gnu.org/gnu/coreutils/coreutils-${CORE_UTILS_VERSION}.tar.xz";
		sha256 = sha256:013xx0qvc20d286gfyiibqgjdlpsidyxvaq4dd4lmzvihmwd15fb;
	};
	patches = [(
		 fetchpatch {
		 	url = "https://raw.githubusercontent.com/jarun/advcpmv/${commit}/advcpmv-${ADVCPMV_VERSION}-${CORE_UTILS_VERSION}.patch";
		 	hash = "sha256-4fdqpkENPfra4nFQU4+xNrlfq6Dw/2JIZXUOMmdMtcM=";
		 }
	)];
	buildPhase = ''
		./configure
		make
	'';
	installPhase = ''
		mkdir -p $out/bin
		cp ./src/cp $out/bin/advcp
		cp ./src/mv $out/bin/advmv
		ln -s $out/bin/advcp $out/bin/acp
		ln -s $out/bin/advcp $out/bin/cpg
		ln -s $out/bin/advmv $out/bin/amv
		ln -s $out/bin/advmv $out/bin/mvg
	'';
}
```
