From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcachefs-tools: 1.4.1 -> 1.7.0
Date: Tue, 23 Apr 2024 17:35:13 +0000
Message-ID: <304761.rc1576636665@nixpkgs.nixlore.dev>
In-Reply-To: <304761.patch.f2033d6f01c9@nixpkgs.nixlore.dev>
References: <304761@nixpkgs.nixlore.dev> <304761.patch.f2033d6f01c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304761#discussion_r1576636665
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
> @@ -65,20 +57,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +  # FIXME: Try enabling this once the default linux kernel is at least 6.7
> +  doCheck = false; # needs bcachefs module loaded on builder
>  
>    preCheck = lib.optionalString (!fuseSupport) ''
>      rm tests/test_fuse.py
>    '';
> +  checkPhase = "./target/release/bcachefs version";

What's the point of setting this if `doCheck` is `false`?
