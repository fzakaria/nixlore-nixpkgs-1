From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: unpin apple-sdk_11
Date: Fri, 03 Jan 2025 17:01:23 +0000
Message-ID: <370445.rc1901985011@nixpkgs.nixlore.dev>
In-Reply-To: <370445.patch.074fad5dbc86@nixpkgs.nixlore.dev>
References: <370445@nixpkgs.nixlore.dev> <370445.patch.074fad5dbc86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370445#discussion_r1901985011
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.23.nix b/pkgs/development/compilers/go/1.23.nix
> @@ -64,7 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ lib.optionals (stdenv.hostPlatform.libc == "glibc") [ stdenv.cc.libc.static ];
>  
>    depsTargetTargetPropagated = lib.optionals stdenv.targetPlatform.isDarwin [
> -    apple-sdk_11
>      xcbuild
>    ];

BTW, I’m not sure we need `xcbuild` here any more. `xcrun` is in the `stdenv` already and I’d be surprised if many Go packages need `xcodebuild` itself. cc @zowoq
