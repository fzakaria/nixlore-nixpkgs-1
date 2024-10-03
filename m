From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 21:21:50 +0000
Message-ID: <346043.rc1786858028@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786152189@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786152189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786858028
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/plists.nix b/pkgs/by-name/ap/apple-sdk/common/plists.nix
> @@ -0,0 +1,307 @@
> [...]
> +  Info = {
> +    CFBundleIdentifier = "com.apple.platform.${lib.toLower xcodePlatform}";
> +    Type = "Platform";
> +    Name = lib.toLower xcodePlatform;
> +  };
> +
> +  # These files are all based off of Xcode spec fies found in
> +  # /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/Library/Xcode/PrivatePlugIns/IDEOSXSupportCore.ideplugin/Contents/Resources.

This file was moved [from xcbuild][1] because these definitions need to be in the platform definition in the SDK for xcbuild to work. If Apple introduces a new Xcode project format that xcbuild doesn’t understand, divergence is probably the least of our problems.

[1]: https://github.com/NixOS/nixpkgs/blob/51299433482c463e36fc8997c1b19f40fa7374c5/pkgs/development/tools/xcbuild/platforms.nix.
