From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 22:39:10 +0000
Message-ID: <346043.rc1786912464@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786271778@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786271778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786912464
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22326,7 +22326,14 @@ with pkgs;
> [...]
> +    else callPackage ../development/libraries/ncurses {
> +      # ncurses is included in the SDK. Avoid an infinite recursion by using a bootstrap stdenv.
> +      stdenv =
> +        if stdenv.isDarwin then
> +          darwin.bootstrapStdenv
> +        else
> +          stdenv;
> +    };

No idea re: `useiOSPrebuilt`. That was there already. If I had to guess, it’s to use the ncurses in the iOS SDK.
