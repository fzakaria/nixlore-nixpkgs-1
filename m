From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Tue, 28 Nov 2023 00:58:29 +0000
Message-ID: <269356.rc1406951205@nixpkgs.nixlore.dev>
In-Reply-To: <269356.patch.80472e375406@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev> <269356.patch.80472e375406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#discussion_r1406951205
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
> @@ -35,10 +35,13 @@ in {
> [...]
>        inherit package-linux package-darwin;
> +      recurseForRelease = false;
>  
>        jdk-hotspot = callPackage package.jdk-hotspot {};
>        jre-hotspot = callPackage package.jre-hotspot {};
> +    } // lib.optionalAttrs (package?jdk-openj9) {
>        jdk-openj9  = callPackage package.jdk-openj9  {};
> +    } // lib.optionalAttrs (package?jre-openj9) {

This should be a separate commit
