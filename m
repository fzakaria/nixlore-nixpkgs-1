From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages.bolt: add experimental bolt hook
Date: Sun, 27 Apr 2025 06:36:18 +0000
Message-ID: <375435.rc2062410050@nixpkgs.nixlore.dev>
In-Reply-To: <375435.rc2061411520@nixpkgs.nixlore.dev>
References: <375435@nixpkgs.nixlore.dev> <375435.rc2061411520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375435#discussion_r2062410050
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/bolt/setup-hook.sh.in b/pkgs/development/compilers/llvm/common/bolt/setup-hook.sh.in
> @@ -0,0 +1,16 @@
> [...]
> +    if ! @readelf@ --program-headers "$i" | grep -q LOAD; then continue; fi
> +
> +    llvm-bolt "$i" -o $(dirname "$i")/.bolt-$(basename "$i") "${boltFlags[@]-}"
> +    mv $(dirname "$i")/.bolt-$(basename "$i") "$i"
> +  done < <(find "$prefix" -type f -print0)
> +}
> +
> +if [ -z "${dontUseBolt-}" ]; then

Not sure
