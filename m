From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk: set dontCheckForBrokenSymlinks
Date: Thu, 23 Jan 2025 08:40:50 +0000
Message-ID: <376043.rc1926575183@nixpkgs.nixlore.dev>
In-Reply-To: <376043.patch.9cdac5fc5225@nixpkgs.nixlore.dev>
References: <376043@nixpkgs.nixlore.dev> <376043.patch.9cdac5fc5225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376043#discussion_r1926575183
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/package.nix b/pkgs/by-name/ap/apple-sdk/package.nix
> @@ -59,6 +59,8 @@ stdenvNoCC.mkDerivation (
>  
>      dontConfigure = true;
>  
> +    dontCheckForBrokenSymlinks = true;

```suggestion
    # reflexive symlink $out/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.3.sdk
    #                    /System/Library/PrivateFrameworks/CoreSymbolication.framework/Versions/A/A
    dontCheckForBrokenSymlinks = true;
```
