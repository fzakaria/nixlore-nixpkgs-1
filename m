From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setbfree: add upstream patch to fix build
Date: Thu, 16 Nov 2023 14:22:23 +0000
Message-ID: <267376.rc1395770694@nixpkgs.nixlore.dev>
In-Reply-To: <267376.patch.9c678ae11834@nixpkgs.nixlore.dev>
References: <267376@nixpkgs.nixlore.dev> <267376.patch.9c678ae11834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267376#discussion_r1395770694
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/setbfree/default.nix b/pkgs/applications/audio/setbfree/default.nix
> @@ -10,7 +10,13 @@ stdenv.mkDerivation  rec {
> [...]
> +    hash = "sha256-e/cvD/CtT8dY1lYcsZ21DC8pNqKXqKfC/eRXX8k01eI=";
> +  };
> +
> +  patches = fetchpatch {
> +    name = "ui-add-lGL.patch";
> +    url = "https://github.com/pantherb/setBfree/commit/756437db43fbf5481f101d8fc695f8b11192047f.patch";
> +    hash = "sha256-49PYTayD4TchAApfFvj3DLc4EBTxH8LYx48TtdSRwwA=";
>    };

```suggestion
  patches = [
    (fetchpatch {
      name = "ui-add-lGL.patch";
      url = "https://github.com/pantherb/setBfree/commit/756437db43fbf5481f101d8fc695f8b11192047f.patch";
      hash = "sha256-49PYTayD4TchAApfFvj3DLc4EBTxH8LYx48TtdSRwwA=";
    })
  ];
```
