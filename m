From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM + GNOME crashes after 20 seconds with autologin, systemd initrd, and plymouth enabled.
Date: Tue, 13 Aug 2024 20:07:13 +0000
Message-ID: <309190.c2287037441@nixpkgs.nixlore.dev>
In-Reply-To: <309190@nixpkgs.nixlore.dev>
References: <309190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309190#issuecomment-2287037441
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have bad news for you about, like, half the things in Nixpkgs.

# 🤣 
Yeah, this, exactly. 

I agree there are some big mysteries lurking in here, raising such questions as "why the hell is anything working" and "what are reference counts and why are they so inscrutable" and "could we not for just once" among others.

When I read your patch, I think the following: there's a reference count being dropped in some other section of code. That reference count going to zero means that another piece of code somewhere else, likely unrelated, sees a TTY that it didn't expect, picks it, and that rapidly becomes the wrong choice. By virtue of holding a reference to `tty0` over this section of code, the race condition no longer occurs.

That may be entirely wrong, and definitely doesn't hold up to "root cause analysis" levels of scrutiny.

But even at that level of specificity, it passes my bar for "let's keep going on dropping scripted stage1".
