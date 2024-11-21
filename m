From: "carlocab" <carlocab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghostscript-10.04.0
Date: Thu, 21 Nov 2024 17:35:59 +0000
Message-ID: <355377.c2491866527@nixpkgs.nixlore.dev>
In-Reply-To: <355377@nixpkgs.nixlore.dev>
References: <355377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355377#issuecomment-2491866527
X-GitHub-Login: carlocab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a newbie of nix, but I think the derivation should add something like `wrapProgram $out/bin/gs --set DYLD_LIBRARY_PATH  $out/lib` in the `postBuild` if we are on macOS.

This solution doesn't scale, because every binary that links with `libgs.dylib` (or other ghostscript libraries) will need to do something like this. It doesn't work as-is for libraries that link to `libgs.dylib` either.

The right thing to do is to build the ghostscript libraries with the correct install names. This can be done using the approach suggested at https://github.com/NixOS/nixpkgs/issues/355377#issuecomment-2472096698. Or you can use `install_name_tool`, but you probably don't want to patch binaries if you can avoid it.
