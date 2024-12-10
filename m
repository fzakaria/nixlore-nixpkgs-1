From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix cross eval issues
Date: Tue, 10 Dec 2024 15:15:06 +0000
Message-ID: <362546.rc1878291267@nixpkgs.nixlore.dev>
In-Reply-To: <362546.rc1876515540@nixpkgs.nixlore.dev>
References: <362546@nixpkgs.nixlore.dev> <362546.rc1876515540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362546#discussion_r1878291267
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
> @@ -47,6 +47,8 @@ let
>      else
>        targetPlatform.darwinMinVersion;
>  
> +  targetDarwinPlatform = if (targetPlatform.darwinPlatform != null) then targetPlatform.darwinPlatform else "null";

Removed the other changes and only changed the `hostPlatform.isDarwin` to `targetPlatform.isDarwin`. There are other conditionals which are probably wrong but not going to touch them.
