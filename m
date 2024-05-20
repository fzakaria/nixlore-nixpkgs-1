From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang_27: init 27.0; erlang_27-rc3: remove
Date: Mon, 20 May 2024 19:07:16 +0000
Message-ID: <313173.rc1607162668@nixpkgs.nixlore.dev>
In-Reply-To: <313173.rc1607063982@nixpkgs.nixlore.dev>
References: <313173@nixpkgs.nixlore.dev> <313173.rc1607063982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313173#discussion_r1607162668
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17180,7 +17180,7 @@ with pkgs;
>    };
>  
>    inherit (beam.interpreters)
> -    erlang erlang_27-rc3 erlang_26 erlang_25 erlang_24
> +    erlang erlang_27 erlang_26 erlang_25 erlang_24

To remove package, add an alias:

> erlang_27-rc3 = throw "erlang_27-rc3 has been removed in favor of newer versions."; # added 2024-05-20

To: https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/aliases.nix#L343

You need 3 commits: One for:
* adding the new erlang version.
* bumping the erlang tag
* removing the old version. (Including an alias that warns of package unavailability.) I think, this package should be removed because it is a release candidate, and it is not for an edge tag.
