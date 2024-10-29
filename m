From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bb: fix darwin / clang
Date: Tue, 29 Oct 2024 07:35:14 +0000
Message-ID: <351820.rc1820264593@nixpkgs.nixlore.dev>
In-Reply-To: <351820.patch.338e666e6bd8@nixpkgs.nixlore.dev>
References: <351820@nixpkgs.nixlore.dev> <351820.patch.338e666e6bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351820#discussion_r1820264593
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bb/default.nix b/pkgs/applications/misc/bb/default.nix
> @@ -9,19 +9,24 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  patches = [
> +    # add / update include files to get function prototypes
> +    ./included-files-updates.diff
> +  ];
> +
> +  nativeBuildInputs = [ autoreconfHook ];

Is this necessary on darwin? The original configure script seems ok to me, at least on GNU.
