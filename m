From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] element-desktop: 1.11.87 -> 1.11.89, element-{web,desktop}: move to pkgs/by-name, format
Date: Thu, 19 Dec 2024 14:44:35 +0000
Message-ID: <365951.rc1892354755@nixpkgs.nixlore.dev>
In-Reply-To: <365951.patch.1d5dcb8bed58@nixpkgs.nixlore.dev>
References: <365951@nixpkgs.nixlore.dev> <365951.patch.1d5dcb8bed58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365951#discussion_r1892354755
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
> @@ -13,21 +13,19 @@
> [...]
> -  pinData = import ./pin.nix;
> +  pinData = import ./element-desktop-pin.nix;
>    inherit (pinData.hashes) desktopSrcHash desktopYarnHash;
>    executableName = "element-desktop";
> -  keytar = callPackage ./keytar { inherit Security AppKit; };
> -  seshat = callPackage ./seshat { inherit CoreServices; };
> +  keytar = callPackage ./keytar { inherit (darwin.apple_sdk.frameworks) Security AppKit; };
> +  seshat = callPackage ./seshat { inherit (darwin.apple_sdk.frameworks) CoreServices; };

```suggestion
  seshat = callPackage ./seshat {  };
```
