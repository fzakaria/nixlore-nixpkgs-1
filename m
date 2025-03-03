From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.http2-client: fix w/ current http2, tls, network
Date: Mon, 03 Mar 2025 18:31:55 +0000
Message-ID: <386711.rc1977987949@nixpkgs.nixlore.dev>
In-Reply-To: <386711.rc1977886767@nixpkgs.nixlore.dev>
References: <386711@nixpkgs.nixlore.dev> <386711.rc1977886767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386711#discussion_r1977987949
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2734,13 +2734,17 @@ self: super: {
> [...]
> +  http2-client = appendPatches [
>      (fetchpatch {
> -      name = "http2-client-fix-build-with-http2-5.2.patch";
> -      url = "https://github.com/haskell-grpc-native/http2-client/commit/952a57d1138dc31863a5e387dbda67cbdfcfd9f4.patch";
> -      sha256 = "1q0n7338rjz7zl6xpw51lljp7xw1gl128s1d5877kfil3fc23npp";
> -    }) super.http2-client;
> +      name = "http2-client-fix-build-with-http2-5.3.patch";
> +      url = "https://github.com/haskell-grpc-native/http2-client/pull/97/commits/95143e4843253913097838ab791ef39ddfd90b33.patch";

In my experience the recommended change is more stable. It‘s not rock solid according to reports I‘ve heard, but it’s the best we can do.
