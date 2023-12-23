From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] treewide: Fix appimageTools breakages, use pname instead of name
Date: Sat, 23 Dec 2023 23:06:43 +0000
Message-ID: <273719.rc1435732163@nixpkgs.nixlore.dev>
In-Reply-To: <273719.patch.435f6a4f3ebc@nixpkgs.nixlore.dev>
References: <273719@nixpkgs.nixlore.dev> <273719.patch.435f6a4f3ebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273719#discussion_r1435732163
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lbry/default.nix b/pkgs/applications/video/lbry/default.nix
> @@ -23,9 +21,6 @@ in appimageTools.wrapAppImage rec {
>  
>    # General fixup
>    extraInstallCommands = ''
> -    # Firstly, rename the executable to lbry for convinence
> -    mv $out/bin/${name} $out/bin/lbry

```suggestion
    mv $out/bin/${pname} $out/bin/lbry
```
