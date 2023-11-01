From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaribcaption: init at 1.1.1
Date: Wed, 01 Nov 2023 01:12:19 +0000
Message-ID: <264675.rc1378301120@nixpkgs.nixlore.dev>
In-Reply-To: <264675.patch.4ae49638cd9d@nixpkgs.nixlore.dev>
References: <264675@nixpkgs.nixlore.dev> <264675.patch.4ae49638cd9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264675#discussion_r1378301120
X-GitHub-Login: h7x4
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

I hope you don't mind me asking, but I thought the whole purpose of `pkgs/by-name` was to avoid `all-packages.nix`, with the exception of [changing implicit defaults](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults). Is this commonplace for darwin packages?
