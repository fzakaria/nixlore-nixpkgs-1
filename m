From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `enableFakechroot` doesn't work on darwin
Date: Mon, 15 Jul 2024 09:28:13 +0000
Message-ID: <327311.c2228065389@nixpkgs.nixlore.dev>
In-Reply-To: <327311@nixpkgs.nixlore.dev>
References: <327311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327311#issuecomment-2228065389
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The “macOS containers” thing is third‐party software that involves disabling System Integrity Protection. macOS doesn’t really have the namespacing features you’d need for containers. You could do it with VMs, but Apple’s EULA restricts you to two of those simultaneously. So containers on macOS are not really a thing, for the most part.

`fakeroot` has been in Homebrew for many years; I wouldn’t be surprised if it used to work better. Or maybe it does work better from Homebrew and there’s something screwy about our build environment that’s breaking it; someone would have to check.
