From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-cli: fix build issue with GCC14
Date: Thu, 26 Dec 2024 06:26:20 +0000
Message-ID: <367932.rc1897672315@nixpkgs.nixlore.dev>
In-Reply-To: <367932.rc1897520684@nixpkgs.nixlore.dev>
References: <367932@nixpkgs.nixlore.dev> <367932.rc1897520684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367932#discussion_r1897672315
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/monero-cli/default.nix b/pkgs/applications/blockchains/monero-cli/default.nix
> @@ -53,7 +52,11 @@ stdenv.mkDerivation rec {
>      hash = "sha256-nDiFJjhsISYM8kTgJUaPYL44iyccnz5+Pd5beBh+lsM=";
>    };
>  
> -  patches = [ ./use-system-libraries.patch ];
> +  patches = [
> +    ./use-system-libraries.patch
> +    # https://github.com/monero-project/monero/pull/9462

Sure!
