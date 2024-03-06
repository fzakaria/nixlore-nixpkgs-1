From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash_unit: patch undeclared dependencies
Date: Wed, 06 Mar 2024 21:41:49 +0000
Message-ID: <271561.rc1515193028@nixpkgs.nixlore.dev>
In-Reply-To: <271561.patch.b14998ec4192@nixpkgs.nixlore.dev>
References: <271561@nixpkgs.nixlore.dev> <271561.patch.b14998ec4192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271561#discussion_r1515193028
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bash_unit/default.nix b/pkgs/tools/misc/bash_unit/default.nix
> @@ -13,6 +17,15 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-c1C+uBo5PSH07VjulCxkmvfj7UYm6emdDAaN00uvAcg=";
>    };
>  
> +  patchPhase = ''
> +    substituteInPlace bash_unit \

These replacements don't apply on 2.2.0+.
