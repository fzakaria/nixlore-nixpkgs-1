From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrpp: 1.1.0 -> 1.2.1
Date: Wed, 03 Sep 2025 05:55:10 +0000
Message-ID: <420930.rc2317838556@nixpkgs.nixlore.dev>
In-Reply-To: <420930.rc2265577311@nixpkgs.nixlore.dev>
References: <420930@nixpkgs.nixlore.dev> <420930.rc2265577311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420930#discussion_r2317838556
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdrpp/package.nix b/pkgs/by-name/sd/sdrpp/package.nix
> @@ -90,7 +91,7 @@ stdenv.mkDerivation rec {
>        --replace "codec2.h" "codec2/codec2.h"
>      # Since the __TIME_ and __DATE__ is canonicalized in the build,
>      # use our qualified version shown in the programs window title.
> -    substituteInPlace core/src/version.h --replace "1.1.0" "$version"
> +    substituteInPlace core/src/version.h --replace "1.1.0" "$version" # Upstream haven't updated their version number from 1.1.0

While you update the git rev, you forgot to update the hash, that still is

```
hash = "sha256-R4xWeqdHEAaje37VQaGlg+L2iYIOH4tXMHvZkZq4SDU=";
```

Furthermore, since we're already here, I'd consider update to the current commit of master, update the git date and set the proper hash of the last commit.
