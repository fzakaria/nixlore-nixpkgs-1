From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deltachat-desktop: 1.44.1 -> 1.46.0 (fix build and outdated electron)
Date: Mon, 17 Jun 2024 16:13:49 +0000
Message-ID: <320554.rc1643070186@nixpkgs.nixlore.dev>
In-Reply-To: <320554.patch.9f6230fbccb2@nixpkgs.nixlore.dev>
References: <320554@nixpkgs.nixlore.dev> <320554.patch.9f6230fbccb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320554#discussion_r1643070186
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix b/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix
> @@ -76,10 +76,6 @@ buildNpmPackage rec {
>      VERSION_INFO_GIT_REF = src.rev;
>    };
>  
> -  preBuild = ''
> -    rm -r node_modules/deltachat-node/node/prebuilds

Aren't there other prebuilds we should delete now? I think we have to use deltachat-rpc-server.
