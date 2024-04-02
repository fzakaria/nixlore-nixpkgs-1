From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kid3: build with qt6 and KDE support
Date: Tue, 02 Apr 2024 08:43:21 +0000
Message-ID: <300720.rc1547417708@nixpkgs.nixlore.dev>
In-Reply-To: <300720.rc1546663882@nixpkgs.nixlore.dev>
References: <300720@nixpkgs.nixlore.dev> <300720.rc1546663882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300720#discussion_r1547417708
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32484,7 +32484,9 @@ with pkgs;
>  
>    khard = callPackage ../applications/misc/khard { };
>  
> -  kid3 = libsForQt5.callPackage ../applications/audio/kid3 { };
> +  kid3 = qt6Packages.callPackage ../applications/audio/kid3 { };
> +
> +  kid3-qt = qt6Packages.callPackage ../applications/audio/kid3 { withKDE = false; };

If  the main version with KDE integration  is called `kid3`, then it's natural to call the other `kid3-no-kde`.

Further, calling the second one `kid3-qt` gives me the misleading impression the other one has no Qt dependencies.
