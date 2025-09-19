From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cygwin: add as a cross-compilation target, and get bash.exe to compile
Date: Fri, 19 Sep 2025 22:23:08 +0000
Message-ID: <354137.rc2364670375@nixpkgs.nixlore.dev>
In-Reply-To: <354137.rc1891471706@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev> <354137.rc1891471706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137#discussion_r2364670375
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
> @@ -107,6 +107,8 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  makeFlags = [ ];

> Please don't make the code more complicated just to avoid a mass rebuild.

I agree with this sentiment, but I'm struggling with how to handle in my update of this PR.

I don't want to put the whole thing through staging, because I want to prove that it has no impact on other platforms, but sometimes these attribute changes are coupled with more substantial changes.

My instinct is to try to avoid rebuilds in master, and then do a cleanup change in staging afterward.

Anyone know if there's been any thought put into this as a systemic problem?
