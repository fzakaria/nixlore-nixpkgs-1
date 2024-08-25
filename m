From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbluray: fix withJava
Date: Sun, 25 Aug 2024 04:56:48 +0000
Message-ID: <310447.rc1730210652@nixpkgs.nixlore.dev>
In-Reply-To: <310447.rc1730174740@nixpkgs.nixlore.dev>
References: <310447@nixpkgs.nixlore.dev> <310447.rc1730174740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310447#discussion_r1730210652
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbluray/default.nix b/pkgs/development/libraries/libbluray/default.nix
> @@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
>  
>    propagatedBuildInputs = lib.optional withAACS libaacs;
>  
> +  env.JAVA_HOME = jdk17.home; # Fails at runtime without this

Good catch. Rebased and updated.
