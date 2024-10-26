From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: add aarch64-linux support
Date: Sat, 26 Oct 2024 21:24:00 +0000
Message-ID: <351355.rc1817932073@nixpkgs.nixlore.dev>
In-Reply-To: <351355.patch.1dd2806ccf8c@nixpkgs.nixlore.dev>
References: <351355@nixpkgs.nixlore.dev> <351355.patch.1dd2806ccf8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351355#discussion_r1817932073
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -93,6 +94,11 @@ in buildNpmPackage rec {
>      libsecret
>    ];
>  
> +  bitwardenDesktopNativeArch = {
> +    aarch64 = "arm64";
> +    x86_64  = "x64";
> +  }.${stdenv.hostPlatform.parsed.cpu.name} or throw "bitwarden-desktop: unsupported CPU family ${stdenv.hostPlatform.parsed.cpu.name}";

```suggestion
  bitwardenDesktopNativeArch = {
    aarch64 = "arm64";
    x86_64  = "x64";
  }.${stdenv.hostPlatform.parsed.cpu.name} or (throw "bitwarden-desktop: unsupported CPU family ${stdenv.hostPlatform.parsed.cpu.name}");
```

and move this up into the let block, please.
