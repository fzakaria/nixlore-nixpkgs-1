From: "alejandro-colomar" <alejandro-colomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-pages: 6.05.01 -> 6.7
Date: Tue, 16 Apr 2024 22:05:11 +0000
Message-ID: <300797.c2059993375@nixpkgs.nixlore.dev>
In-Reply-To: <300797@nixpkgs.nixlore.dev>
References: <300797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300797#issuecomment-2059993375
X-GitHub-Login: alejandro-colomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please try the following branch. It should fix both the _install_(1) and the `$SHELL` issues.
> > https://www.alejandro-colomar.es/src/alx/linux/man-pages/man-pages.git/log/?h=contrib
> > If you confirm it's good for you, I'll push the changes to master.
> 
> I noticed it's already in `master`. Works for me as is on `darwin` test box. Tested againt commit edae09f52109d240facd2c71c2f13c062ed084ad "share/mk/: build-pdf-book: Fix chapter bookmarks".
> 
> Thank you!

You're welcome :-)

> One more minor problem I noticed is that darwin has a case-insensitive filesystem by default. It lumps these two together in a single file:
> 
> ```
> $ find -iname nan.3
> ./man3/NAN.3
> ./man3/nan.3
> $ find -iname _Exit.2
> ./man2/_Exit.2
> ./man2/_exit.2
> ```

Yup.  I knew about this one.  I guess you'll have to live with it.  I don't see a solution.  Maybe try to use a different file system.

> 
> `git` complains that one of the file as always clobbered. And installed man page is probably incorrect.

Yeah, I reproduced it in the past, when I had a macbook in a job.  Also in a Windows computer (back when I used Windows for games :).  I wasn't able to do man-pages' stuff there.

> Don't know if `man` allows for file names to differ from entries it contains.

I'm not sure if I understand what you say.  Can you reword?
