From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deltachat-desktop: 1.40.4 -> unstable-2023-11-02 (security)
Date: Fri, 03 Nov 2023 09:10:08 +0000
Message-ID: <265024.rc1381338389@nixpkgs.nixlore.dev>
In-Reply-To: <265024.patch.fcb19bae00e9@nixpkgs.nixlore.dev>
References: <265024@nixpkgs.nixlore.dev> <265024.patch.fcb19bae00e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265024#discussion_r1381338389
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdeltachat/default.nix b/pkgs/development/libraries/libdeltachat/default.nix
> @@ -35,13 +36,25 @@ stdenv.mkDerivation rec {
> [...]
>        "lettre-0.9.2" = "sha256-+hU1cFacyyeC9UGVBpS14BWlJjHy90i/3ynMkKAzclk=";
> -      "quinn-proto-0.9.2" = "sha256-N1gD5vMsBEHO4Fz4ZYEKZA8eE/VywXNXssGcK6hjvpg=";
>      };
>    };
>  
> +  outputs = [ "bin" "out" ];
> +
> +  preBuild = ''

This one is quite interesting because it allows to automate account setup i.e. in home-manager.
