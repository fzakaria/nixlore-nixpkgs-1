From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pianoteq: refactor, bump versions
Date: Sun, 29 Dec 2024 13:05:05 +0000
Message-ID: <351222.rc1899127812@nixpkgs.nixlore.dev>
In-Reply-To: <351222.patch.c37011b656b4@nixpkgs.nixlore.dev>
References: <351222@nixpkgs.nixlore.dev> <351222.patch.c37011b656b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351222#discussion_r1899127812
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pianoteq/default.nix b/pkgs/applications/audio/pianoteq/default.nix
> @@ -1,31 +1,33 @@
> [...]
> +, writeShellScript
>  }:
>  let
>    versionForFile = v: builtins.replaceStrings [ "." ] [ "" ] v;
>  
> +  archdirs =
> +    if stdenv.isx86_64 then ["x86-64bit" "amd64"]
> +    else if stdenv.isAarch64 then ["arm-64bit" "arm"]

```suggestion
    if stdenv.hostPlatform.isx86_64 then ["x86-64bit" "amd64"]
    else if stdenv.hostPlatform.isAarch64 then ["arm-64bit" "arm"]
```
