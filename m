From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jwt-cli: refactor
Date: Thu, 09 Jan 2025 13:54:47 +0000
Message-ID: <371254.rc1908846250@nixpkgs.nixlore.dev>
In-Reply-To: <371254.patch.3441c3be20d3@nixpkgs.nixlore.dev>
References: <371254@nixpkgs.nixlore.dev> <371254.patch.3441c3be20d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371254#discussion_r1908846250
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jw/jwt-cli/package.nix b/pkgs/by-name/jw/jwt-cli/package.nix
> @@ -13,16 +14,16 @@ rustPlatform.buildRustPackage rec {
> [...]
>    };
>  
>    cargoHash = "sha256-M/9b+iPufq0S7P2PdPYIDS1to5WAtJbS3O/+NfO3sbY=";
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> -  buildInputs = lib.optional stdenv.hostPlatform.isDarwin Security;
> +  buildInputs = lib.optional stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.Security ];

```suggestion
```
I think that you should be able to get rid of this entirely. (thanks to the darwin stdenv refactor).
