From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maple-mono: 6.4 -> 7.0
Date: Mon, 17 Mar 2025 19:26:04 +0000
Message-ID: <390400.rc1999473285@nixpkgs.nixlore.dev>
In-Reply-To: <390400.rc1999460246@nixpkgs.nixlore.dev>
References: <390400@nixpkgs.nixlore.dev> <390400.rc1999460246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390400#discussion_r1999473285
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2429,12 +2429,52 @@ with pkgs;
>  
>    maliit-keyboard = libsForQt5.callPackage ../applications/misc/maliit-keyboard { };
>  
> -  maple-mono = (callPackage ../data/fonts/maple-font { }).Mono;
> +  maple-mono-truetype = (callPackage ../data/fonts/maple-font { }).truetype;

How about `recurseIntoAttrs` and make it like:

this
```
nix-repl> legacyPackages.x86_64-linux.maple-mono.
legacyPackages.x86_64-linux.maple-mono.CN
legacyPackages.x86_64-linux.maple-mono.CN-unhinted
legacyPackages.x86_64-linux.maple-mono.NF
legacyPackages.x86_64-linux.maple-mono.NF-CN
legacyPackages.x86_64-linux.maple-mono.NF-CN-unhinted
legacyPackages.x86_64-linux.maple-mono.NF-unhinted
legacyPackages.x86_64-linux.maple-mono.NL-CN
legacyPackages.x86_64-linux.maple-mono.NL-CN-unhinted
legacyPackages.x86_64-linux.maple-mono.NL-NF
legacyPackages.x86_64-linux.maple-mono.NL-NF-CN
legacyPackages.x86_64-linux.maple-mono.NL-NF-CN-unhinted
legacyPackages.x86_64-linux.maple-mono.NL-NF-unhinted
legacyPackages.x86_64-linux.maple-mono.NL-OTF
legacyPackages.x86_64-linux.maple-mono.NL-TTF
legacyPackages.x86_64-linux.maple-mono.NL-TTF-AutoHint
legacyPackages.x86_64-linux.maple-mono.NL-Variable
legacyPackages.x86_64-linux.maple-mono.NL-Woff2
legacyPackages.x86_64-linux.maple-mono.Normal-CN
legacyPackages.x86_64-linux.maple-mono.Normal-CN-unhinted
legacyPackages.x86_64-linux.maple-mono.Normal-NF
legacyPackages.x86_64-linux.maple-mono.Normal-NF-CN
legacyPackages.x86_64-linux.maple-mono.Normal-NF-CN-unhinted
legacyPackages.x86_64-linux.maple-mono.Normal-NF-unhinted
legacyPackages.x86_64-linux.maple-mono.Normal-OTF
legacyPackages.x86_64-linux.maple-mono.Normal-TTF
legacyPackages.x86_64-linux.maple-mono.Normal-TTF-AutoHint
legacyPackages.x86_64-linux.maple-mono.Normal-Variable
legacyPackages.x86_64-linux.maple-mono.Normal-Woff2
legacyPackages.x86_64-linux.maple-mono.NormalNL-CN
legacyPackages.x86_64-linux.maple-mono.NormalNL-CN-unhinted
legacyPackages.x86_64-linux.maple-mono.NormalNL-NF
legacyPackages.x86_64-linux.maple-mono.NormalNL-NF-CN
legacyPackages.x86_64-linux.maple-mono.NormalNL-NF-CN-unhinted
legacyPackages.x86_64-linux.maple-mono.NormalNL-NF-unhinted
legacyPackages.x86_64-linux.maple-mono.NormalNL-OTF
legacyPackages.x86_64-linux.maple-mono.NormalNL-TTF
legacyPackages.x86_64-linux.maple-mono.NormalNL-TTF-AutoHint
legacyPackages.x86_64-linux.maple-mono.NormalNL-Variable
legacyPackages.x86_64-linux.maple-mono.NormalNL-Woff2
legacyPackages.x86_64-linux.maple-mono.opentype
legacyPackages.x86_64-linux.maple-mono.override
legacyPackages.x86_64-linux.maple-mono.overrideDerivation
legacyPackages.x86_64-linux.maple-mono.recurseForDerivations
legacyPackages.x86_64-linux.maple-mono.truetype
legacyPackages.x86_64-linux.maple-mono.truetype-autohint
legacyPackages.x86_64-linux.maple-mono.variable
legacyPackages.x86_64-linux.maple-mono.woff2
```
