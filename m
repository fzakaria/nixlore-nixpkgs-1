From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebengine: replace targetPlatform with hostPlatform
Date: Mon, 04 Dec 2023 03:07:25 +0000
Message-ID: <267292.c1837767512@nixpkgs.nixlore.dev>
In-Reply-To: <267292@nixpkgs.nixlore.dev>
References: <267292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267292#issuecomment-1837767512
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bet the difference on darwin is coming from https://github.com/NixOS/nixpkgs/blob/72061433dd3711fe9a06b177323e4ffd4a81847a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix#L66-L69

which overrides `darwinSdkVersion` for `targetPlatform` but not `hostPlatform`. It seems like Qt was definitely aiming to get the higher `CMAKE_OSX_DEPLOYMENT_TARGET = "11.0"` set there; they went out of their way to override stdenv on darwin accordingly: 

https://github.com/NixOS/nixpkgs/blob/91ac57c627e3e0f0e446d06d42bb9c9a9e09733e/pkgs/development/libraries/qt-6/default.nix#L30

And this is presumably per the upstream platform support being [macOS 11, 12, 13](https://doc.qt.io/qt-6/macos.html) but nothing older.

So, while this change seems logically correct (qtWebEngine isn't a cross-compiler and should use `hostPlatform`, I think darwin.apple_sdk_11_0 would need to be fixed to set `hostPlatform` as well to make that all work out.

Either that or qtwebengine should just be literally coding CMAKE_OSX_DEPLOYMENT_TARGET=11.0 (the minimum per upstream's requirements), and not trying to make different binaries per host revision. greping nixpkgs for CMAKE_OSX_DEPLOYMENT_TARGET  seems to find that more often, and it would make for fewer distinct builds...
