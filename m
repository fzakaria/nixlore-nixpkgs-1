From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] splice.nix: make `pkgs` `splicedPackages`
Date: Thu, 31 Oct 2024 18:05:38 +0000
Message-ID: <349316.rc1824948885@nixpkgs.nixlore.dev>
In-Reply-To: <349316.patch.41960fcdacba@nixpkgs.nixlore.dev>
References: <349316@nixpkgs.nixlore.dev> <349316.patch.41960fcdacba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349316#discussion_r1824948885
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -151,6 +151,8 @@ in
>  
>    newScope = extra: lib.callPackageWith (pkgsForCall // extra);
>  
> +  pkgs = if actuallySplice then splicedPackages // { recurseForDerivations = false; } else pkgs;

@Ericson2314 
I wonder why you didn't do this instead of adding `__splicedPackages`? https://github.com/NixOS/nixpkgs/commit/f27f491784cd19abca6494ae28306deeea17c613
