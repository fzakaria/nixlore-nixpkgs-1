From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] klee: make llvmPackages and uclibc overridable
Date: Sun, 16 Jun 2024 06:00:32 +0000
Message-ID: <304204.rc1641621466@nixpkgs.nixlore.dev>
In-Reply-To: <304204.rc1641620950@nixpkgs.nixlore.dev>
References: <304204@nixpkgs.nixlore.dev> <304204.rc1641620950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304204#discussion_r1641621466
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/klee/default.nix b/pkgs/applications/science/logic/klee/default.nix
> @@ -30,19 +29,43 @@
> [...]
> +  if versionAtLeast version  (toString minLLVMVersion)
> +     && versionOlder version (toString (maxLLVMVersion + 1)) then
> +    llvmPackages
> +  else
> +    throw "Unsupported LLVM version: ${version} (must be in ${toString minLLVMVersion} to ${toString maxLLVMVersion})";
> +
> +  # The chosen version of klee-uclibc.
> +  chosenKleeuClibc =

This actually is something else: it's defaulting it to the builtin klee-uclibc if the callPackage input is null.
