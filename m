From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.collidoscope: cleanup, fix tests in the darwin sandbox
Date: Wed, 02 Apr 2025 21:44:18 +0000
Message-ID: <395476.rc2025645636@nixpkgs.nixlore.dev>
In-Reply-To: <395476.patch.f3dbef37ea78@nixpkgs.nixlore.dev>
References: <395476@nixpkgs.nixlore.dev> <395476.patch.f3dbef37ea78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395476#discussion_r2025645636
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/collidoscope/default.nix b/pkgs/development/python-modules/collidoscope/default.nix
> @@ -37,10 +45,12 @@ buildPythonPackage rec {
>      "-v"
>    ];
>  
> -  meta = with lib; {
> +  __darwinAllowLocalNetworking = true;

I'm curious why this one is needed?
