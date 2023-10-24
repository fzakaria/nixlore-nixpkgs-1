From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunshine: 0.20.0 -> 0.21.0
Date: Tue, 24 Oct 2023 08:14:20 +0000
Message-ID: <262591.rc1369782198@nixpkgs.nixlore.dev>
In-Reply-To: <262591.patch.df1b52eda2f6@nixpkgs.nixlore.dev>
References: <262591@nixpkgs.nixlore.dev> <262591.patch.df1b52eda2f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262591#discussion_r1369782198
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sunshine/default.nix b/pkgs/servers/sunshine/default.nix
> @@ -109,13 +102,25 @@ stdenv.mkDerivation rec {
> [...]
>      amf-headers
> +    intel-media-sdk
>      svt-av1
>      libappindicator
> +    libnotify
>    ] ++ lib.optionals cudaSupport [
>      cudaPackages.cudatoolkit
>    ];

```suggestion
  ] ++ lib.optionals stdenv.isx86_64 [
    intel-media-sdk
  ]
```
