From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiiudownloader: init at 2.27
Date: Sat, 21 Oct 2023 20:11:15 +0000
Message-ID: <262581.rc1367792255@nixpkgs.nixlore.dev>
In-Reply-To: <262581.patch.947a49d7b1b4@nixpkgs.nixlore.dev>
References: <262581@nixpkgs.nixlore.dev> <262581.patch.947a49d7b1b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262581#discussion_r1367792255
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wiiudownloader/package.nix b/pkgs/by-name/wi/wiiudownloader/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +}:
> +
> +let
> +
> +  # https://github.com/Xpl0itU/WiiUDownloader/blob/main/grabTitles.py
> +  gtitles = fetchurl {
> +    url = "https://napi.nbg01.v10lator.de/db";
> +    hash = "sha256-neJnqAiKloZHlmzuW+h7+EcS+WYRr98dhfv3noCwDmI=";

Since the output of this URL changes frequently, the hash also does, I already have a hash mismatch:
```console
error: hash mismatch in fixed-output derivation '/nix/store/66b8ysh4v5j385kymp7gw6r8xyfwfav7-db.drv':
         specified: sha256-neJnqAiKloZHlmzuW+h7+EcS+WYRr98dhfv3noCwDmI=
            got:    sha256-I8RSdWJjQUBG4VRBLMOxUn6t3pA2C28dMjBNNhktFQY=
```
