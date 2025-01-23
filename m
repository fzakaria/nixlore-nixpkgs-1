From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages.bolt: add experimental bolt hook
Date: Thu, 23 Jan 2025 22:23:35 +0000
Message-ID: <375435.rc1927760292@nixpkgs.nixlore.dev>
In-Reply-To: <375435.patch.7ce253fab230@nixpkgs.nixlore.dev>
References: <375435@nixpkgs.nixlore.dev> <375435.patch.7ce253fab230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375435#discussion_r1927760292
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/bolt/setup-hook.sh.in b/pkgs/development/compilers/llvm/common/bolt/setup-hook.sh.in
> @@ -0,0 +1,16 @@
> [...]
> +
> +function boltFixupPhase {
> +  local i
> +  while IFS= read -r -d $'\0' i; do
> +    if ! isELF "$i"; then continue; fi
> +    if ! @readelf@ --program-headers "$i" | grep -q LOAD; then continue; fi
> +
> +    llvm-bolt "$i" -o $(dirname "$i")/.bolt-$(basename "$i") "${boltFlags[@]-}"

So far as I understand, for bolt to be able to meaningfully optimize it needs profile data; do you have any plans to have a mechanism to provide that?
