From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lix: init at 2.90-beta.1
Date: Sat, 11 May 2024 22:45:47 +0000
Message-ID: <310194.rc1597517694@nixpkgs.nixlore.dev>
In-Reply-To: <310194.rc1597516892@nixpkgs.nixlore.dev>
References: <310194@nixpkgs.nixlore.dev> <310194.rc1597516892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310194#discussion_r1597517694
X-GitHub-Login: RaitoBezarius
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

I don't have `finalAttrs` in the context, this is a legacy style way of doing things which I copied from Nix to avoid too much divergence.

I suggest to move to `finalAttrs` in a follow-up PR?
