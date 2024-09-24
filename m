From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Libpsl: don't depend on python3
Date: Tue, 24 Sep 2024 15:29:41 +0000
Message-ID: <344209.rc1773594036@nixpkgs.nixlore.dev>
In-Reply-To: <344209.patch.29c3e17d28b4@nixpkgs.nixlore.dev>
References: <344209@nixpkgs.nixlore.dev> <344209.patch.29c3e17d28b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344209#discussion_r1773594036
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpsl/package.nix b/pkgs/by-name/li/libpsl/package.nix
> @@ -23,9 +25,10 @@ stdenv.mkDerivation rec {
>      hash = "sha256-mp9qjG7bplDPnqVUdc0XLdKEhzFoBOnHMgLZdXLNOi0=";
>    };
>  
> -  outputs = [ "out" "dev" ]
> -    # bin/psl-make-dafsa brings a large runtime closure through python3
> -    ++ lib.optional (!stdenv.hostPlatform.isStatic) "bin";

Actually it's not a runtime dependency... Well. Maybe we can keep it for native compilation and only do it for cross.
