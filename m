From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cygwin: add as a cross-compilation target, and get bash.exe to compile
Date: Thu, 19 Dec 2024 09:43:47 +0000
Message-ID: <354137.rc1891471706@nixpkgs.nixlore.dev>
In-Reply-To: <354137.patch.20d2d5b9931b@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev> <354137.patch.20d2d5b9931b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137#discussion_r1891471706
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
> @@ -107,6 +107,8 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  makeFlags = [ ];

Please don't make the code more complicated just to avoid a mass rebuild.  Mass rebuilds are fine.  The bash changes can do to staging separately from the rest of this if you want.
