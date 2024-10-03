From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 12:40:36 +0000
Message-ID: <346043.rc1786152189@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.556790248f75@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.556790248f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786152189
X-GitHub-Login: emilazy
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

I’m a bit worried about what maintaining this is going to be like. Do we have any way of flagging up divergence? I fear this is going to rot until it starts causing mysterious problems that we have trouble diagnosing and fixing.
