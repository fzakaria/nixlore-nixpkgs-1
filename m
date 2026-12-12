From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: remap Darwin libpython debug paths to reduce closure size
Date: Sat, 12 Dec 2026 02:59:24 +0000
Message-ID: <599884.rc4896454741@nixpkgs.nixlore.dev>
In-Reply-To: <599884.patch.8ea46c68b472@nixpkgs.nixlore.dev>
References: <599884@nixpkgs.nixlore.dev> <599884.patch.8ea46c68b472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599884#discussion_r4896454741
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -90,6 +89,8 @@
>      !withMinimalDeps
>      && (stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.is64bit && stdenv.hostPlatform.isLinux)),
>  
> +  remapLibpythonDebugPaths ? stdenv.hostPlatform.isDarwin && stdenv.cc.isClang && enableLTO,

Why does it need to be an argument and not inlined conditional below?
