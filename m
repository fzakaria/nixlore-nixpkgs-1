From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] cc-wrapper: expose a single, consistent libcxx
Date: Sun, 21 Jan 2024 10:50:41 +0000
Message-ID: <282221.rc1460806389@nixpkgs.nixlore.dev>
In-Reply-To: <282221.patch.c940f6ee60f7@nixpkgs.nixlore.dev>
References: <282221@nixpkgs.nixlore.dev> <282221.patch.c940f6ee60f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282221#discussion_r1460806389
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -112,6 +112,13 @@ let
>    gccForLibs_solib = getLib gccForLibs
>      + optionalString (targetPlatform != hostPlatform) "/${targetPlatform.config}";
>  
> +  libcxx =

Can't you just move this into the default expression of `libcxx` in the args set? Or does something *explicitly* pass `libcxx = null`?
