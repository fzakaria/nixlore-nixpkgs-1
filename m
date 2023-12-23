From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttfb: 1.7.0 -> 1.10.0
Date: Sat, 23 Dec 2023 00:11:34 +0000
Message-ID: <267520.rc1435403864@nixpkgs.nixlore.dev>
In-Reply-To: <267520.patch.dcf427140d8a@nixpkgs.nixlore.dev>
References: <267520@nixpkgs.nixlore.dev> <267520.patch.dcf427140d8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267520#discussion_r1435403864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ttfb/default.nix b/pkgs/development/tools/ttfb/default.nix
> @@ -1,40 +1,30 @@
> [...]
>  
> -  nativeBuildInputs = [ pkg-config ];
> -
> -  buildInputs = [
> -    openssl
> -  ] ++ lib.optionals stdenv.isDarwin [
> -    darwin.apple_sdk.frameworks.Security
> -  ];

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin [
    darwin.apple_sdk.frameworks.Security
  ];
```
we still need that according to ofborg
