From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: use ninja for build
Date: Wed, 17 Jul 2024 14:28:14 +0000
Message-ID: <327653.rc1681159096@nixpkgs.nixlore.dev>
In-Reply-To: <327653.rc1680723892@nixpkgs.nixlore.dev>
References: <327653@nixpkgs.nixlore.dev> <327653.rc1680723892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327653#discussion_r1681159096
X-GitHub-Login: tie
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

Node.js has two copies of GYP and this change just extends the existing patch to the second GYP copy. This works fine *with* sandbox, but I'm not really sure how that's supposed to work *without* sandbox since technically nothing stops the build from accessing these paths.

Anyway, this allows us to drop xcbuild from Node.js native build inputs with minor copy-paste modification to an existing patch. I'm leaving refactoring or documenting this behavior to my future self (e.g. if we add split dev output, we can use fake xcbuild in propagatedNativeBuildInputs instead of patching GYP).
