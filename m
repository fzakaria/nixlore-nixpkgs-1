From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbluray: fix withJava
Date: Sat, 24 Aug 2024 23:56:35 +0000
Message-ID: <310447.rc1730174740@nixpkgs.nixlore.dev>
In-Reply-To: <310447.patch.9f796ed55e22@nixpkgs.nixlore.dev>
References: <310447@nixpkgs.nixlore.dev> <310447.patch.9f796ed55e22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310447#discussion_r1730174740
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbluray/default.nix b/pkgs/development/libraries/libbluray/default.nix
> @@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
>  
>    propagatedBuildInputs = lib.optional withAACS libaacs;
>  
> +  env.JAVA_HOME = jdk17.home; # Fails at runtime without this

Shouldn't this be guarded with `lib.optionalString withJava`?
