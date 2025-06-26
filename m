From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: floorp: floorp sometimes crashes when navigating youtube
Date: Thu, 26 Jun 2025 14:41:57 +0000
Message-ID: <418473.c3008743270@nixpkgs.nixlore.dev>
In-Reply-To: <418473@nixpkgs.nixlore.dev>
References: <418473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418473#issuecomment-3008743270
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream doesn't seem to really care about/support the 11.x branch anymore, going by https://github.com/Floorp-Projects/Floorp/issues/1735.
Also, for reference, upstream report: https://github.com/Floorp-Projects/Floorp/issues/1793

The latter says that disabling pulseaudio support (actually: pipewire ..) can solve the problem (for reference, the AUR commit: https://aur.archlinux.org/cgit/aur.git/commit/?h=floorp&id=20b3b286bb9695ded84c1d9835b2ce7d73bacce6).

I'll see if I can actually reproduce it and send a PR doing the same. (Although the AUR package also disables rustc optimizations in the same commit from the looks of it, not splitting changes up properly - so who knows.)
