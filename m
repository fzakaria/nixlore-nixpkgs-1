From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] maven: stop overwriting maven to change jdk, use headless jdk to avoid GUI dependencies
Date: Mon, 15 Jul 2024 18:33:59 +0000
Message-ID: <326566.rc1678240008@nixpkgs.nixlore.dev>
In-Reply-To: <326566.patch.ea0bc3224593@nixpkgs.nixlore.dev>
References: <326566@nixpkgs.nixlore.dev> <326566.patch.ea0bc3224593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326566#discussion_r1678240008
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maven/build-maven-package.nix b/pkgs/by-name/ma/maven/build-maven-package.nix
> @@ -32,6 +34,8 @@ let
>        maven
>      ] ++ args.nativeBuildInputs or [ ];
>  
> +    JAVA_HOME = mvnJdk;

I guess you have to put `env.JAVA_HOME` in both derivations?
