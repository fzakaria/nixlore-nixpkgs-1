From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages.bolt: add experimental bolt hook
Date: Sun, 27 Apr 2025 04:59:56 +0000
Message-ID: <375435.rc2062217030@nixpkgs.nixlore.dev>
In-Reply-To: <375435.rc2061411330@nixpkgs.nixlore.dev>
References: <375435@nixpkgs.nixlore.dev> <375435.rc2061411330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375435#discussion_r2062217030
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/bolt/setup-hook.sh.in b/pkgs/development/compilers/llvm/common/bolt/setup-hook.sh.in
> @@ -0,0 +1,16 @@
> +# shellcheck shell=bash
> +
> +function boltFixupPhase {
> +  local i
> +  while IFS= read -r -d $'\0' i; do
> +    if ! isELF "$i"; then continue; fi
> +    if ! @readelf@ --program-headers "$i" | grep -q LOAD; then continue; fi

I think so? LOAD indicates shared libraries I believe so that's what I used to determine if there's any.
