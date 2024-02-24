From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] add withMailUtils option for Emacs
Date: Sat, 24 Feb 2024 11:34:32 +0000
Message-ID: <291017.c1962334932@nixpkgs.nixlore.dev>
In-Reply-To: <291017@nixpkgs.nixlore.dev>
References: <291017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291017#issuecomment-1962334932
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NEWS entry that introduced that option:

https://git.savannah.gnu.org/cgit/emacs.git/tree/etc/NEWS.26#n180

> ** The new option 'configure --with-mailutils' causes Emacs to rely on
> GNU Mailutils to retrieve email.  It is recommended, and is the
> default if GNU Mailutils is installed.  When '--with-mailutils' is not
> in effect, the Emacs build procedure by default continues to build and
> install a limited 'movemail' substitute that retrieves POP3 email only
> via insecure channels.  To avoid this problem, use either
> '--with-mailutils' or '--without-pop' when configuring; '--without-pop'
> is the default on platforms other than native MS-Windows.

So we may not need the `--with-mailutils` line as that would be the default if `mailutils` is found.
