From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyqt6: 6.5.2 -> 6.6.0
Date: Tue, 21 Nov 2023 01:11:06 +0000
Message-ID: <264877.c1820055544@nixpkgs.nixlore.dev>
In-Reply-To: <264877@nixpkgs.nixlore.dev>
References: <264877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264877#issuecomment-1820055544
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those aren't comparable. Your command is equivalent to `nix why-depends --derivation`, which looks at the build time closure, not at the runtime closure.

Okay, regardless the point of the change was to avoid a rebuild of webengine when pyqt is bumped. Even if it is only the build time closure, that is still enough to trigger a rebuild for no reason. qtwebengine is one of the heaviest builds we have, so avoiding rebuilding it for no good reason sounds like a good idea to me.
