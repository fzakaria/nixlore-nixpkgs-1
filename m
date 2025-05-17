From: "Simon-Laux" <Simon-Laux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-tauri: init at 2.25.3
Date: Sat, 17 May 2025 18:46:29 +0000
Message-ID: <398998.c2888534566@nixpkgs.nixlore.dev>
In-Reply-To: <398998@nixpkgs.nixlore.dev>
References: <398998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398998#issuecomment-2888534566
X-GitHub-Login: Simon-Laux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] nvidia drivers problem on wayland: crashes on start unless you give it `WEBKIT_DISABLE_COMPOSITING_MODE=1` environment variable
   - on nvidia this is needed that the app shows something at all
   - on amd it is not needed, but without it there are occasional glitches 
   - this environment flag hurts UI performance by a lot, so it is not ideal
- [ ] macOS does not build because it tries to link to proxy apis that were introduced in macOS 14, but it attempts to build against the sdk for macOS 11, so we need to bump the macos sdk requirement to version 14 somehow.
