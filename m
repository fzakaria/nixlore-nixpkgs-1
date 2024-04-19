From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] replace `libtiff_4_5` with `libtiff_and_tools`, update `hylafaxplus`
Date: Fri, 19 Apr 2024 16:36:46 +0000
Message-ID: <298561.rc1572641625@nixpkgs.nixlore.dev>
In-Reply-To: <298561.rc1571073682@nixpkgs.nixlore.dev>
References: <298561@nixpkgs.nixlore.dev> <298561.rc1571073682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298561#discussion_r1572641625
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23151,8 +23151,16 @@ with pkgs;
>  
>    libtifiles2 = callPackage ../development/libraries/libtifiles2 { };
>  
> -  libtiff = callPackage ../development/libraries/libtiff { };
> -  libtiff_4_5 = callPackage ../development/libraries/libtiff/4.5.nix { };
> +  inherit

Sadly, we can't.  See https://github.com/NixOS/nixpkgs/pull/298561#issuecomment-2016740260 for why this indirection is required at the moment.

I also added a hint on why this is done in the commit message.

We might even add a comment there, but since I'm following the recommended solution, I guess some more such indirections will be added to `all-packages.nix` over time and we probably shouldn't add the same explanatory comment to all of them within the same file.
