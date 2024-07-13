From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-macos: init at 10.15.2-265540
Date: Sat, 13 Jul 2024 20:35:06 +0000
Message-ID: <326770.c2227097429@nixpkgs.nixlore.dev>
In-Reply-To: <326770@nixpkgs.nixlore.dev>
References: <326770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326770#issuecomment-2227097429
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode You're absolutely right - there's also a few of those that are tied to the developer, i.e. `com.apple.security.application-groups`, so removing the signature will break the App Groups.

The `Info.plist` cannot be changed without breaking the signature ( I think), so I need to find another way.
Do you think I can inject a dylib inside the app (via the `DYLD_*` env vars and using a wrapper), despite the app being codesigned and having sandbox turned on?

If that works, I could swizzle a few of the Sparkle methods and make sure it can't auto-update.
