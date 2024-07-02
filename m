From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: change various flags to allow x64 darwin to default to sdk 11.0 when ready
Date: Tue, 02 Jul 2024 23:13:58 +0000
Message-ID: <324155.rc1663267485@nixpkgs.nixlore.dev>
In-Reply-To: <324155.rc1663233321@nixpkgs.nixlore.dev>
References: <324155@nixpkgs.nixlore.dev> <324155.rc1663233321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324155#discussion_r1663267485
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -151,7 +151,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ] ++ lib.optionals stdenv.isDarwin [
>      libedit
>      readline
> -  ] ++ lib.optional (stdenv.isDarwin && !stdenv.isAarch64) (
> +  ] ++ lib.optional (stdenv.isDarwin && apple_sdk ? sdk) (

hmm, webkitgtk is marked as broken on darwin so not sure. i added a comment stating it might not be necessary and switched the check to sdk is < 11
