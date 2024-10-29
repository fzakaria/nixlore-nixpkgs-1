From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bb: fix darwin / clang
Date: Tue, 29 Oct 2024 07:53:12 +0000
Message-ID: <351820.rc1820291443@nixpkgs.nixlore.dev>
In-Reply-To: <351820.rc1820264593@nixpkgs.nixlore.dev>
References: <351820@nixpkgs.nixlore.dev> <351820.rc1820264593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351820#discussion_r1820291443
X-GitHub-Login: paparodeo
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

and gcc14 needs the header modifications to get the function prototypes as well otherwise it error out like clang does. so without this change bb will break on linux once gcc is bumped to gcc14 sometime next year. I know they tried to bump it a month ago but ran into a gcc bug and had to revert.
