From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] maven: stop overwriting maven to change jdk, use headless jdk to avoid GUI dependencies
Date: Wed, 17 Jul 2024 14:25:44 +0000
Message-ID: <326566.rc1681154839@nixpkgs.nixlore.dev>
In-Reply-To: <326566.rc1678240008@nixpkgs.nixlore.dev>
References: <326566@nixpkgs.nixlore.dev> <326566.rc1678240008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326566#discussion_r1681154839
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maven/build-maven-package.nix b/pkgs/by-name/ma/maven/build-maven-package.nix
> @@ -32,6 +34,8 @@ let
>        maven
>      ] ++ args.nativeBuildInputs or [ ];
>  
> +    JAVA_HOME = mvnJdk;

oh, yeah, ofc. I didn't use env because the all derivations using the wrapper must use it or things break.
