From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-node-exporter: move to by-name
Date: Fri, 12 Jul 2024 01:14:37 +0000
Message-ID: <326411.rc1674923011@nixpkgs.nixlore.dev>
In-Reply-To: <326411.patch.486d8c4a3514@nixpkgs.nixlore.dev>
References: <326411@nixpkgs.nixlore.dev> <326411.patch.486d8c4a3514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326411#discussion_r1674923011
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-node-exporter/package.nix b/pkgs/by-name/pr/prometheus-node-exporter/package.nix
> @@ -20,7 +17,7 @@ buildGoModule rec {
>    # FIXME: tests fail due to read-only nix store
>    doCheck = false;
>  
> -  buildInputs = lib.optionals stdenv.isDarwin [ CoreFoundation IOKit ];
> +  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.CoreFoundation darwin.apple_sdk.frameworks.IOKit ];

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ CoreFoundation IOKit ]);
```
