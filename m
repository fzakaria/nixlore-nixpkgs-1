From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] make-derivation.nix: lib.warn if drv.__spliced missing
Date: Wed, 25 Oct 2023 22:24:06 +0000
Message-ID: <263082.rc1372381784@nixpkgs.nixlore.dev>
In-Reply-To: <263082.patch.6a5f5a9986be@nixpkgs.nixlore.dev>
References: <263082@nixpkgs.nixlore.dev> <263082.patch.6a5f5a9986be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263082#discussion_r1372381784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cracklib/default.nix b/pkgs/development/libraries/cracklib/default.nix
> @@ -15,7 +16,7 @@ stdenv.mkDerivation rec {
>      hash = "sha256-yosEmjwtOyIloejRXWE3mOvHSOOVA4jtomlN5Qe6YCA=";
>    };
>  
> -  nativeBuildInputs = lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) buildPackages.cracklib;
> +  nativeBuildInputs = lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) cracklib;

I am trying to get more fit in cross: Shouldn't this use canExecute?
