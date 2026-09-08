From: "larry0x" <larry0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] telegram-mac-bin: init at 13.4.0.283679
Date: Tue, 08 Sep 2026 12:59:57 +0000
Message-ID: <403243.c5585526406@nixpkgs.nixlore.dev>
In-Reply-To: <403243@nixpkgs.nixlore.dev>
References: <403243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403243#issuecomment-5585526406
X-GitHub-Login: larry0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's the common pattern in Nixpkgs. [`nixos-26.05`/pkgs/applications/networking/browsers/firefox-bin/default.nix#L159](https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/applications/networking/browsers/firefox-bin/default.nix#L159)

The Firefox situation is genuinely different. The Firefox Linux and macOS releases are built from the same source codebase, published in the same release directory (https://archive.mozilla.org/pub/firefox/releases/), the same version number. It's the same software built for different platforms.

The Telegram Linux and macOS releases are: built from different source codebases ([telegramdesktop/tdesktop](https://github.com/telegramdesktop/tdesktop) vs [overtake/TelegramSwift](https://github.com/overtake/telegramswift)), different languages (C++ vs Swift), different licenses (GPL-3.0 vs GPL-2.0), different version schemes (tdesktop at 7.x vs TelegramSwift at 12.10), different websites ([desktop.telegram.org](https://desktop.telegram.org/) vs [macos.telegram.org](https://macos.telegram.org/)). They are truly two different software.

A merged package can't even state `version`, `src`, `changelog`, etc. because they are different for Linux vs for macOS.

> I haven't seen binary package with just support for a single platform when upstream clearly provides builds for more than one platform.

This does not describe TelegramSwift. The upstream ([overtake/TelegramSwift](https://github.com/overtake/telegramswift)) provides builds for macOS only. There is no Linux build of this app anywhere on the internet. It is genuinely a package that only provides build for one platform. For cases like this, the precedent is `whatsapp-for-mac`, which only supports `darwin`.
