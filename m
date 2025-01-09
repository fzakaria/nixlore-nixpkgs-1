From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Geary's WebkitGTK bwrap sandboxing crashes
Date: Thu, 09 Jan 2025 19:45:25 +0000
Message-ID: <372459.c2581120436@nixpkgs.nixlore.dev>
In-Reply-To: <372459@nixpkgs.nixlore.dev>
References: <372459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372459#issuecomment-2581120436
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you get the stack trace `coredumpctl`? See https://github.com/NixOS/nixpkgs/issues/369463#issuecomment-2566130262

Also what commit of Nixpkgs did you have on your system?

The hspell issue should be fixed by https://github.com/NixOS/nixpkgs/pull/369595 but it is probably not related, it does not appear to respond to `WEBKIT_DISABLE_SANDBOX_THIS_IS_DANGEROUS=1`.

Though, I think the abort at the end may be caused by the hspell broken pipe freezing webkitgtk. IIRC, I encountered such crashes, even though I did not see anything about `/usr/local/share`.

Note that WebkitGTK should only _try_ to mount `/usr/local/share`: https://github.com/WebKit/WebKit/blob/42df611a2fa35a5274aedb5c4f01394afdfe6d26/Source/WebKit/UIProcess/Launcher/glib/BubblewrapLauncher.cpp#L764
