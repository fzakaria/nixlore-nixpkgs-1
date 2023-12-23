From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] treewide: Fix appimageTools breakages, use pname instead of name
Date: Sat, 23 Dec 2023 23:02:23 +0000
Message-ID: <273719.rc1435731276@nixpkgs.nixlore.dev>
In-Reply-To: <273719.patch.474edbbc5c66@nixpkgs.nixlore.dev>
References: <273719@nixpkgs.nixlore.dev> <273719.patch.474edbbc5c66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273719#discussion_r1435731276
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/golden-cheetah-bin/default.nix b/pkgs/applications/misc/golden-cheetah-bin/default.nix
> @@ -17,7 +17,6 @@ appimageTools.wrapType2 {
>    extraPkgs = pkgs: with pkgs; [ R zlib libusb-compat-0_1 ];
>  
>    extraInstallCommands = ''
> -    mv $out/bin/${pname}-${version} $out/bin/GoldenCheetah

```suggestion
    mv $out/bin/${pname} $out/bin/GoldenCheetah
```
