From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] treewide: Fix appimageTools breakages, use pname instead of name
Date: Sat, 23 Dec 2023 23:05:37 +0000
Message-ID: <273719.rc1435731889@nixpkgs.nixlore.dev>
In-Reply-To: <273719.patch.7fe89a851e0f@nixpkgs.nixlore.dev>
References: <273719@nixpkgs.nixlore.dev> <273719.patch.7fe89a851e0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273719#discussion_r1435731889
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/jbrowse/default.nix b/pkgs/applications/science/biology/jbrowse/default.nix
> @@ -19,9 +19,6 @@ appimageTools.wrapType2 {
>    unshareIpc = false;
>  
>    extraInstallCommands = ''
> -    mkdir -p $out/bin
> -    mv $out/bin/jbrowse-${version} $out/bin/jbrowse-desktop

```suggestion
    mv $out/bin/jbrowse $out/bin/jbrowse-desktop
```
