From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openclonk: fix build
Date: Sat, 03 May 2025 15:07:12 +0000
Message-ID: <403871.rc2072411838@nixpkgs.nixlore.dev>
In-Reply-To: <403871.patch.18abb047dfbc@nixpkgs.nixlore.dev>
References: <403871@nixpkgs.nixlore.dev> <403871.patch.18abb047dfbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403871#discussion_r2072411838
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

Don't remove that, compressing the groups in parallel is broken and will produce weirdly mixed files.
