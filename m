From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: use ninja for build
Date: Wed, 17 Jul 2024 09:19:43 +0000
Message-ID: <327653.rc1680723892@nixpkgs.nixlore.dev>
In-Reply-To: <327653.patch.d162d8e50de2@nixpkgs.nixlore.dev>
References: <327653@nixpkgs.nixlore.dev> <327653.patch.d162d8e50de2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327653#discussion_r1680723892
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/bypass-darwin-xcrun-node16.patch b/pkgs/development/web/nodejs/bypass-darwin-xcrun-node16.patch
> @@ -1,7 +1,42 @@
> [...]
> +         # Since the CLT has no SDK paths anyway, returning None is the
> +         # most sensible route and should still do the right thing.
> +         try:
> +-            return GetStdoutQuiet(["xcrun", "--sdk", sdk, infoitem])
> ++            #return GetStdoutQuiet(["xcrun", "--sdk", sdk, infoitem])
> ++            return {
> ++                "--show-sdk-platform-path": "/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform",
> ++                "--show-sdk-path": "/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.15.sdk",

How does this work with the build sandbox?
