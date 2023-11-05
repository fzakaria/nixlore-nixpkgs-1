From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deltachat-desktop: 1.40.4 -> unstable-2023-11-03
Date: Sun, 05 Nov 2023 04:49:34 +0000
Message-ID: <265396.rc1382506335@nixpkgs.nixlore.dev>
In-Reply-To: <265396.patch.ca7c2d02b183@nixpkgs.nixlore.dev>
References: <265396@nixpkgs.nixlore.dev> <265396.patch.ca7c2d02b183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265396#discussion_r1382506335
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdeltachat/default.nix b/pkgs/development/libraries/libdeltachat/default.nix
> @@ -17,30 +18,32 @@
> [...]
> -    outputHashes = {
> -      "email-0.0.21" = "sha256-Ys47MiEwVZenRNfenT579Rb17ABQ4QizVFTWUq3+bAY=";
> -      "encoded-words-0.2.0" = "sha256-KK9st0hLFh4dsrnLd6D8lC6pRFFs8W+WpZSGMGJcosk=";
> -      "lettre-0.9.2" = "sha256-+hU1cFacyyeC9UGVBpS14BWlJjHy90i/3ynMkKAzclk=";
> -      "quinn-proto-0.9.2" = "sha256-N1gD5vMsBEHO4Fz4ZYEKZA8eE/VywXNXssGcK6hjvpg=";
> -    };
> -  };
> +  cargoDeps = rustPlatform.importCargoLock cargoLock;

If this doesn't need any hashes, we usually drop the lock file from the repository (as it blows up nixpkgs in size among other things)
