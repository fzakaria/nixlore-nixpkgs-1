From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc{10,12}: fix builds on aarch64-darwin
Date: Mon, 22 Jul 2024 22:38:05 +0000
Message-ID: <329205.rc1687210333@nixpkgs.nixlore.dev>
In-Reply-To: <329205.rc1687204828@nixpkgs.nixlore.dev>
References: <329205@nixpkgs.nixlore.dev> <329205.rc1687204828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329205#discussion_r1687210333
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
> @@ -156,15 +156,21 @@ in
> [...]
>      # ff4bf32 is the commit from https://github.com/gcc-mirror/gcc/releases/tag/releases%2Fgcc-11.4.0
>      url = "https://github.com/iains/gcc-11-branch/compare/ff4bf326d03e750a8d4905ea49425fe7d15a04b8..gcc-11.4-darwin-r0.diff";
>      hash = "sha256-6prPgR2eGVJs7vKd6iM1eZsEPCD1ShzLns2Z+29vlt4=";
>    }) ];
> +  "10" = [ (fetchpatch {
> +      # There are no upstream release tags in https://github.com/iains/gcc-10-branch.
> +      # ff4bf32 is the commit from https://github.com/gcc-mirror/gcc/releases/tag/releases%2Fgcc-10.5.0
> +      url = "https://github.com/iains/gcc-10-branch/compare/d04fe5541c53cb16d1ca5c80da044b4c7633dbc6...gcc-10-5Dr0-pre-0.diff";

Unfortunately, no. Both seem to do the same thing with a commit. I’ll fix the commit hash in the comment though.

Once a release is done for 10.5-darwin (since this seems to be a pre-release branch on top of the GCC 10.5 release), I can open an issue to see if it can be tagged.
