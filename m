From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] flang,flang-rt: init for LLVM 21+
Date: Fri, 25 Apr 2025 08:24:48 +0000
Message-ID: <391942.rc2059792792@nixpkgs.nixlore.dev>
In-Reply-To: <391942.patch.11f9ea159871@nixpkgs.nixlore.dev>
References: <391942@nixpkgs.nixlore.dev> <391942.patch.11f9ea159871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391942#discussion_r2059792792
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/flang/default.nix b/pkgs/development/compilers/llvm/common/flang/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +    hardeningUnsupportedFlags = [
> +      "zerocallusedregs"
> +      "stackprotector"
> +    ];
> +  };
> +
> +  meta = llvm_meta // {

Please add `requiredSystemFeatures = [ "big-parallel" ];` above this line similarly to llvm and https://github.com/NixOS/nixpkgs/pull/401669, which is intended to prevent OOM when there are large parallel items to build.
