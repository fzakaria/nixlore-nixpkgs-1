From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] oracle-instantclient: support aarch64-darwin
Date: Tue, 03 Sep 2024 21:21:09 +0000
Message-ID: <335529.rc1742705016@nixpkgs.nixlore.dev>
In-Reply-To: <335529.patch.7ec6cf05642e@nixpkgs.nixlore.dev>
References: <335529@nixpkgs.nixlore.dev> <335529.patch.7ec6cf05642e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335529#discussion_r1742705016
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/oracle-instantclient/default.nix b/pkgs/development/libraries/oracle-instantclient/default.nix
> @@ -102,13 +123,18 @@ stdenv.mkDerivation {
> [...]
>  
> -  nativeBuildInputs = [ makeWrapper unzip ]
> +  nativeBuildInputs = [makeWrapper]
>      ++ optional stdenv.isLinux autoPatchelfHook
> -    ++ optional stdenv.isDarwin fixDarwinDylibNames;
> +    ++ optional stdenv.isDarwin fixDarwinDylibNames
> +    ++ optional (arch != "macos.arm64") [unzip]
> +    ++ optional (arch == "macos.arm64") [_7zz];

```suggestion
    ++ optional (arch != "macos.arm64") unzip
    ++ optional (arch == "macos.arm64") _7zz;
```
