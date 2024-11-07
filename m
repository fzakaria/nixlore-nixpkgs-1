From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] avalanchego: 1.11.11 -> 1.12.0-initial-poc.6
Date: Thu, 07 Nov 2024 02:21:55 +0000
Message-ID: <351441.rc1831962558@nixpkgs.nixlore.dev>
In-Reply-To: <351441.patch.0720e51827fa@nixpkgs.nixlore.dev>
References: <351441@nixpkgs.nixlore.dev> <351441.patch.0720e51827fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351441#discussion_r1831962558
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avalanchego/package.nix b/pkgs/by-name/av/avalanchego/package.nix
> @@ -1,26 +1,31 @@
> [...]
>    proxyVendor = true;
>  
> -  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ IOKit ];
> +  vendorHash = "sha256-slu0f0Y33aGuVpN5pZcRp9RJAXcLnZyUNO7pFdm+HrY=";
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> +    darwin.apple_sdk.frameworks.IOKit
> +  ];

```suggestion
```
