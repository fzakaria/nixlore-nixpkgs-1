From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dioxus-cli: 0.5.7 -> 0.6.0
Date: Wed, 11 Dec 2024 14:38:55 +0000
Message-ID: <363956.rc1880325300@nixpkgs.nixlore.dev>
In-Reply-To: <363956.patch.9fbce356852a@nixpkgs.nixlore.dev>
References: <363956@nixpkgs.nixlore.dev> <363956.patch.9fbce356852a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363956#discussion_r1880325300
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dioxus-cli/package.nix b/pkgs/by-name/di/dioxus-cli/package.nix
> @@ -1,42 +1,49 @@
> [...]
>    ];
>  
> +  buildInputs =
> +    [ openssl ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      darwin.apple_sdk.frameworks.CoreServices
> +      darwin.apple_sdk.frameworks.SystemConfiguration
> +    ];

```suggestion
```
This whole thing can be dropped thanks to the recent darwin sdk rework.
