From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lix: init at 2.90-beta.1
Date: Sat, 11 May 2024 22:38:09 +0000
Message-ID: <310194.rc1597516892@nixpkgs.nixlore.dev>
In-Reply-To: <310194.patch.3388179c48fa@nixpkgs.nixlore.dev>
References: <310194@nixpkgs.nixlore.dev> <310194.patch.3388179c48fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310194#discussion_r1597516892
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix
> @@ -0,0 +1,286 @@
> [...]
> +    # hardeningDisable = lib.optional stdenv.hostPlatform.isMusl "fortify";
> +    separateDebugInfo = stdenv.isLinux && !enableStatic;
> +    enableParallelBuilding = true;
> +
> +    passthru = {
> +      inherit aws-sdk-cpp boehmgc;
> +      tests = {
> +        misc = nixosTests.misc.lix.passthru.override { nixPackage = self; };

should this be `nixPackage = finalAttrs;` instead?
