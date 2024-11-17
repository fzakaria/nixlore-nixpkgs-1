From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cffi: fix tests on FreeBSD
Date: Sun, 17 Nov 2024 23:52:45 +0000
Message-ID: <329076.c2481683721@nixpkgs.nixlore.dev>
In-Reply-To: <329076@nixpkgs.nixlore.dev>
References: <329076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329076#issuecomment-2481683721
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch isn’t actually specific to old SDK versions, it’s specific to using upstream `libffi` on macOS rather than Apple’s fork. Options include depending on `darwin.libffi` to just use the real thing, setting the `-DFFI_AVAILABLE_APPLE` compile flag, or just removing the condition upstream since https://groups.google.com/g/python-cffi/c/xU0Usa8dvhk seems lukewarm on that.
