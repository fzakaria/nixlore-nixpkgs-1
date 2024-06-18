From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome: many apps don't react at ctrl+backspace
Date: Tue, 18 Jun 2024 15:52:18 +0000
Message-ID: <320799.c2176436983@nixpkgs.nixlore.dev>
In-Reply-To: <320799@nixpkgs.nixlore.dev>
References: <320799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320799#issuecomment-2176436983
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone reported similar issue on Matrix few days ago.

In GNOME Tweaks, go to _Keyboard_ → _Additional Layout Options_ → _Key sequence to kill the X server_, and uncheck `Ctrl`+`Alt`+`Backspace`.

I confirmed in a clean NixOS VM that `/org/gnome/desktop/input-sources/xkb-options` dconf value contains `terminate:ctrl_alt_bksp`, which should not be happening. We need to determine why that is the case. **Edit:** looks like that has been [enabled 14 years ago](https://github.com/NixOS/nixpkgs/commit/5456815016195630c0d07b4f25465515b5c72e4f) so maybe something else broke.
