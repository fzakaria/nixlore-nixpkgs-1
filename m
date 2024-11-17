From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: fix build
Date: Sun, 17 Nov 2024 09:49:47 +0000
Message-ID: <356450.c2481090717@nixpkgs.nixlore.dev>
In-Reply-To: <356450@nixpkgs.nixlore.dev>
References: <356450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356450#issuecomment-2481090717
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ https://github.com/NixOS/nixpkgs/blob/8b5b90584ee6f8033634990f07072a92e1cdeaf0/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix#L207-L209

https://github.com/NixOS/nixpkgs/blob/a2337e4f6c23dbebe63dc2de4c998f4f2b8d1526/pkgs/build-support/dart/build-dart-application/default.nix#L60

https://github.com/NixOS/nixpkgs/blob/a2337e4f6c23dbebe63dc2de4c998f4f2b8d1526/pkgs/build-support/dart/build-dart-application/generators.nix#L41-L45

BuildFlutterApplication actually is a wrapper of buildDartApplication. 

Args from buildFlutterApplication will be passed to buildDartApplication and the package-config-with-root.json. However, It doesn't have cargoDepsCopy. Before that, substituteInPlace won't report error if file doesn't exist but now It will.

So that's caused by https://github.com/NixOS/nixpkgs/pull/350216.

UPD: indent was OK now.
