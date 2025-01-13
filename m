From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add aarch64-linux
Date: Mon, 13 Jan 2025 20:19:31 +0000
Message-ID: <373536.rc1913760055@nixpkgs.nixlore.dev>
In-Reply-To: <373536.patch.934768bf103f@nixpkgs.nixlore.dev>
References: <373536@nixpkgs.nixlore.dev> <373536.patch.934768bf103f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373536#discussion_r1913760055
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -10,20 +10,32 @@ let
> [...]
> -  src = appimageTools.wrapType2 { inherit version pname src; };
> +  supportedPlatforms = [
> +    "x86_64-linux"
> +    "aarch64-linux"
> +  ];
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  src = sources.${stdenvNoCC.hostPlatform.system};

```suggestion
  inherit (stdenvNoCC) hostPlatform;
  archLabel = if hostPlatform.isx86_64
    then
      "x86_64"
    else if hostPlatform.isAarch64
    then
      "arm64"
    else
      throw "Unsupported architecture '${hostPlatform}'";
  src = fetchurl {
    url = "https://download.todesktop.com/230313mzl4w4u92/cursor-0.44.11-build-250103fqxdt5u9z-arm64.AppImage";
    hash = hashes.${hostPlatform.system};
  };
```
