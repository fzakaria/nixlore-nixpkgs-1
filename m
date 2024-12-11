From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ant: use upstream launcher script
Date: Wed, 11 Dec 2024 02:25:20 +0000
Message-ID: <364094.rc1879225054@nixpkgs.nixlore.dev>
In-Reply-To: <364094.patch.d6c13b5cf475@nixpkgs.nixlore.dev>
References: <364094@nixpkgs.nixlore.dev> <364094.patch.d6c13b5cf475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364094#discussion_r1879225054
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ant/package.nix b/pkgs/by-name/an/ant/package.nix
> @@ -11,6 +11,8 @@ stdenv.mkDerivation (finalAttrs: {
>    pname = "ant";
>    version = "1.10.15";
>  
> +  buildInputs = [ jre ];

> Also, will this change make it so that we don't actually need to add both jdk and ant into nativeBuildInputs when using ant?
> 
> Also also, `jdk` vs `jre`? (I'd say `jdk`)
> --@TomaSajt

> From my testing, if we use `jdk`, that is the case, but setting it to `jdk` makes it difficult to use a different version of Java without overriding ant.
> --Me

> Is there a reason that we shouldn't have consumers explicitly specify a JDK?
> --Me
