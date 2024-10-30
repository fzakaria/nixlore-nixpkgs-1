From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bb: fix darwin / clang
Date: Wed, 30 Oct 2024 21:59:05 +0000
Message-ID: <351820.rc1823466628@nixpkgs.nixlore.dev>
In-Reply-To: <351820.rc1820264593@nixpkgs.nixlore.dev>
References: <351820@nixpkgs.nixlore.dev> <351820.rc1820264593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351820#discussion_r1823466628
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

Ok, I guess it's time to retire the 26 years old configure script.
