From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk22: add version test
Date: Sun, 08 Sep 2024 17:54:03 +0000
Message-ID: <340117.rc1749310135@nixpkgs.nixlore.dev>
In-Reply-To: <340117.rc1748975672@nixpkgs.nixlore.dev>
References: <340117@nixpkgs.nixlore.dev> <340117.rc1748975672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340117#discussion_r1749310135
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/22.nix b/pkgs/development/compilers/openjdk/22.nix
> @@ -254,6 +255,14 @@ stdenv.mkDerivation (finalAttrs: {
>    pos = __curPos;
>    meta = import ./meta.nix lib featureVersion;
>  
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgram = "${placeholder "out"}/bin/java";
> +  versionCheckProgramArg = "${./JavaGetVersionTest.java}";

right, `java --version` is good enough, I'm removing the `JavaGetVersionTest.java` file.
