From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openclonk: fix build
Date: Sat, 03 May 2025 20:43:34 +0000
Message-ID: <403871.rc2072463438@nixpkgs.nixlore.dev>
In-Reply-To: <403871.rc2072411838@nixpkgs.nixlore.dev>
References: <403871@nixpkgs.nixlore.dev> <403871.rc2072411838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403871#discussion_r2072463438
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openclonk/package.nix b/pkgs/by-name/op/openclonk/package.nix
> @@ -51,52 +60,47 @@ stdenv.mkDerivation {
>      })
>    ];
>  
> -  enableParallelInstalling = false;

Hmm, might be fine then if that serializes things with ninja.

The problem is that c4group puts its temporary files all in the same directory, so if two c4group processes run in parallel and are processing files with the same name (which is pretty common in the game files), you end up with mixed files from different groups, often without failing the build.
