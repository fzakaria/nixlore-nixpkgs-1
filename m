From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickhouse: 24.3.7.30 -> 25.3.3.42
Date: Fri, 25 Apr 2025 19:11:43 +0000
Message-ID: <401723.rc2060762751@nixpkgs.nixlore.dev>
In-Reply-To: <401723.patch.6dbec0e85435@nixpkgs.nixlore.dev>
References: <401723@nixpkgs.nixlore.dev> <401723.patch.6dbec0e85435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401723#discussion_r2060762751
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
> @@ -13,36 +12,27 @@
> [...]
> -      if stdenv.hostPlatform.isDarwin then
> -        darwin.apple_sdk_11_0.llvmPackages_16.stdenv
> -      else
> -        llvmPackages.stdenv
> -    ).mkDerivation;
> +  mkDerivation = llvmPackages.stdenv.mkDerivation;
>  in
>  mkDerivation rec {

```suggestion
in
stdenv.mkDerivation rec {
```
