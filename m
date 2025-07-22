From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium,google-chrome: download view on non-NixOS Linux causes crash
Date: Tue, 22 Jul 2025 21:40:55 +0000
Message-ID: <413500.c3104911845@nixpkgs.nixlore.dev>
In-Reply-To: <413500@nixpkgs.nixlore.dev>
References: <413500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413500#issuecomment-3104911845
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried taking a quick look at stack trace and source code, it seems like the gtk in chrome crashed after 47479 recursive call of `real_choose_icon`. And this recursive call is introduced a few months ago https://gitlab.gnome.org/GNOME/gtk/-/commit/e84380c72c2d47d4da6b3eb31577a5dbe376dc59 , so it looks somewhat suspicious.

Unfortunately I don't have time to look into it further, I guess I'll simply leave a comment here and left this to other people. It's possible that other distro simply haven't pick up the latest commits from gtk yet so their chrome are not crashing
