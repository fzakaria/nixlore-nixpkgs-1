From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}: use common libunwind
Date: Thu, 11 Apr 2024 21:25:51 +0000
Message-ID: <303447.rc1561766883@nixpkgs.nixlore.dev>
In-Reply-To: <303447.patch.ae92b08fd436@nixpkgs.nixlore.dev>
References: <303447@nixpkgs.nixlore.dev> <303447.patch.ae92b08fd436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303447#discussion_r1561766883
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  prePatch = lib.optionalString (lib.versionAtLeast release_version "15" && lib.versionOlder release_version "18") ''
> +    cd ../${pname}
> +    chmod -R u+w .
> +  '';
> +
> +  postPatch = lib.optionalString (lib.versionAtLeast release_version "15" && lib.versionOlder release_version "18") ''
> +    cd ../runtimes
> +  '';

what changed in 18?
