From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGo{Module,Package}: Support PIE mode on Linux
Date: Wed, 25 Sep 2024 00:48:40 +0000
Message-ID: <344325.rc1774261953@nixpkgs.nixlore.dev>
In-Reply-To: <344325.patch.5b41d6257f5c@nixpkgs.nixlore.dev>
References: <344325@nixpkgs.nixlore.dev> <344325.patch.5b41d6257f5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344325#discussion_r1774261953
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/package.nix b/pkgs/build-support/go/package.nix
> @@ -87,16 +93,19 @@ let
> [...]
>  
>      GO111MODULE = "off";
>      GOTOOLCHAIN = "local";
>      GOFLAGS = GOFLAGS ++ lib.optional (!allowGoReference)  "-trimpath" ;
>  
>      GOARM = toString (lib.intersectLists [(stdenv.hostPlatform.parsed.cpu.version or "")] ["5" "6" "7"]);
>  
> -    # If not set to an explicit value, set the buildid empty for reproducibility.

Comment shouldn't be removed.
