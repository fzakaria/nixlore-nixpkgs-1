From: "larry0x" <larry0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] telegram-mac-bin: init at 13.4.0.283679
Date: Tue, 08 Sep 2026 04:48:34 +0000
Message-ID: <403243.c5579408371@nixpkgs.nixlore.dev>
In-Reply-To: <403243@nixpkgs.nixlore.dev>
References: <403243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403243#issuecomment-5579408371
X-GitHub-Login: larry0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @yzhou216, there are two different Telegram desktop apps:
- C++/Qt (https://github.com/telegramdesktop/tdesktop). It targets Windows, Linux, and macOS. Website is [desktop.telegram.org](https://desktop.telegram.org/).
- Swift (https://github.com/overtake/telegramswift). It targets macOS only. Website is https://macos.telegram.org/.

The C++/Qt one already exists in nixpkgs: [`telegram-desktop`](https://search.nixos.org/packages?channel=unstable&query=telegram-desktop#show=telegram-desktop). This PR contains only the Swift one.

The Swift one is generally considered the better one on Mac. But it can't be built from source, for two reasons:
- The lack of Xcode in nixpkgs.
- The GitHub repo has not been updated since July 2025. This is why this PR sets `license = unfree`, despite the repo is GPL-2.0.

My opinion is to name it something like `telegram-swift`, to make it clear it's _not_ the C++/Qt one and does _not_ target Linux, and to align with the GitHub repo name. Or `telegram-swift-bin` to emphasize it's the binary release, not built from source. Of course open to your suggestions.
