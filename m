From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.jdk: 21.0.4 -> 21.0.6, jetbrains.jcef: 867 -> 1014
Date: Fri, 23 May 2025 20:12:49 +0000
Message-ID: <406654.rc2105355507@nixpkgs.nixlore.dev>
In-Reply-To: <406654.patch.1920962911d8@nixpkgs.nixlore.dev>
References: <406654@nixpkgs.nixlore.dev> <406654.patch.1920962911d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406654#discussion_r2105355507
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/jcef.nix b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
> @@ -278,11 +276,6 @@ stdenv.mkDerivation rec {
>      + ''
>  
>        cd ../jcef
> -      cp "$THRIFT_DIR"/"$THRIFT_JAR" .
> -      cp "$JB_TOOLS_DIR"/common/thrift-module-info.java module-info.java
> -      javac --patch-module org.apache.thrift=$THRIFT_JAR module-info.java
> -      jar uf $THRIFT_JAR module-info.class
> -      rm module-info.class module-info.java

I do not know much about this, but is THRIFT_JAR used anywhere else than Jetbrains IDEs? If yes, then perhaps add a release note mentioning this breaking change.
