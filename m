From: "baodrate" <baodrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwarden-desktop: Biometric login not supported
Date: Wed, 16 Sep 2026 09:39:50 +0000
Message-ID: <371479.c5695357150@nixpkgs.nixlore.dev>
In-Reply-To: <371479@nixpkgs.nixlore.dev>
References: <371479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371479#issuecomment-5695357150
X-GitHub-Login: baodrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * `~/.mozilla` must already exist before opening bitwarden-desktop, so that bitwarden-desktop can pass it's check to automatically install the native-messaging-hosts file

note that in the current releases of firefox this _should_ be `${XDG_CONFIG_HOME:-$HOME/.config}/mozilla/` but firefox apparently is still looking in `~/.mozilla/native-messaging-hosts`[^1], so we can't even patch bitwarden to look in the correct directory

[^1]: see: https://bugzilla.mozilla.org/show_bug.cgi?id=2005167
