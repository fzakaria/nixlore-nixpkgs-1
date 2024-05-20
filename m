From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools: fix wrapper build on FreeBSD native
Date: Mon, 20 May 2024 14:35:42 +0000
Message-ID: <311762.rc1606865445@nixpkgs.nixlore.dev>
In-Reply-To: <311762.patch.9f76d1347c78@nixpkgs.nixlore.dev>
References: <311762@nixpkgs.nixlore.dev> <311762.patch.9f76d1347c78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311762#discussion_r1606865445
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -60,6 +60,7 @@
>  , postLinkSignHook ? null, signingUtils ? null
>  }:
>  
> +assert propagateDoc -> bintools ? man;

Is this one still necessary?  It's not explained in the commit message.
