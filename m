From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebengine: replace targetPlatform with hostPlatform
Date: Mon, 04 Dec 2023 10:33:50 +0000
Message-ID: <267292.c1838262384@nixpkgs.nixlore.dev>
In-Reply-To: <267292@nixpkgs.nixlore.dev>
References: <267292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267292#issuecomment-1838262384
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, while this change seems logically correct (qtWebEngine isn't a cross-compiler and should use `hostPlatform`, I think darwin.apple_sdk_11_0 would need to be fixed to set `hostPlatform` as well to make that all work out.

Yes, and this has actually been reported in https://github.com/NixOS/nixpkgs/pull/238993#discussion_r1237108135. So for now `CMAKE_OSX_DEPLOYMENT_TARGET` should probably just be hardcoded to `11.0` .

> And this is presumably per the upstream platform support being [macOS 11, 12, 13](https://doc.qt.io/qt-6/macos.html) but nothing older.

Yes, once again. A modern approach would be `stdenv = if stdenv.isDarwin then overrideSDK stdenv "11.0" else stdenv`, but this was introduced very recently. As a result, all Qt 6 applications were built with, for example, frameworks from `darwin.apple_sdk_11_0.frameworks` explicitly.
