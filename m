From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] haskellPackages: Assorted build fixes
Date: Thu, 19 Sep 2024 02:47:00 +0000
Message-ID: <342755.rc1766072098@nixpkgs.nixlore.dev>
In-Reply-To: <342755.rc1765746866@nixpkgs.nixlore.dev>
References: <342755@nixpkgs.nixlore.dev> <342755.rc1765746866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342755#discussion_r1766072098
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1912,6 +1918,9 @@ self: super: {
>    # https://github.com/Gabriella439/Haskell-Pipes-HTTP-Library/pull/17
>    pipes-http = doJailbreak super.pipes-http;
> 
> +  # 2024-09-18: transformers <0.6
> +  pipes-extras = doJailbreak super.pipes-extras;

Aha. The test-suite component still has `transformers <0.6`.

https://hackage.haskell.org/package/pipes-extras-1.0.15/revision/8.cabal
