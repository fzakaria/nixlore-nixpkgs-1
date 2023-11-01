From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaribcaption: init at 1.1.1
Date: Wed, 01 Nov 2023 01:19:47 +0000
Message-ID: <264675.rc1378303811@nixpkgs.nixlore.dev>
In-Reply-To: <264675.rc1378301120@nixpkgs.nixlore.dev>
References: <264675@nixpkgs.nixlore.dev> <264675.rc1378301120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264675#discussion_r1378303811
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22450,6 +22450,10 @@ with pkgs;
>  
>    libarchive-qt = libsForQt5.callPackage ../development/libraries/libarchive-qt { };
>  
> +  libaribcaption = callPackage ../by-name/li/libaribcaption/package.nix {
> +    inherit (darwin.apple_sdk.frameworks) CoreFoundation CoreGraphics CoreText;
> +  };

Yes, e.g.

```nix
    cargo-rdme = callPackage ../by-name/ca/cargo-rdme/package.nix {
      inherit (darwin.apple_sdk.frameworks) Security;
    };
```
