From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Mon, 15 Jan 2024 08:57:27 +0000
Message-ID: <276050.rc1452084450@nixpkgs.nixlore.dev>
In-Reply-To: <276050.patch.15b87fdcd9dd@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev> <276050.patch.15b87fdcd9dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#discussion_r1452084450
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15805,10 +15805,10 @@ with pkgs;
> [...]
> -  flutterPackages =
> -    recurseIntoAttrs (callPackage ../development/compilers/flutter { });
> -  flutter-unwrapped = flutterPackages.stable;
> -  flutter = flutterPackages.wrapFlutter flutter-unwrapped;
> +  flutterPackages = recurseIntoAttrs (callPackage ../development/compilers/flutter { });
> +  flutter = flutterPackages.stable;
> +  flutter316 = flutterPackages.v3_16;
> +  flutter313 = flutterPackages.v3_13;

```suggestion
  flutter313 = flutterPackages.v3_13;
  flutter316 = flutterPackages.v3_16;
```

The update script changes the order to this.
