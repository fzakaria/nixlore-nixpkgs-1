From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] afuse: fix darwin build
Date: Tue, 05 Nov 2024 20:06:32 +0000
Message-ID: <353727.c2458057051@nixpkgs.nixlore.dev>
In-Reply-To: <353727@nixpkgs.nixlore.dev>
References: <353727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353727#issuecomment-2458057051
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From some Internet research, I suspect that a correct fix for macOS is something like what is here: https://codeberg.org/a-j-wood/pv/src/branch/main/src/pv/transfer.c#L217
>
> ```
> #ifdef HAVE_FDATASYNC
>   if (sync_after_write && nwritten >= 0) {
>     /*
>      * Ignore non IO errors, such as EBADFD (bad file
>      * descriptor), EINVAL (non syncable fd, such as a
>      * pipe), etc - only return an error on EIO.
>      */
> #if defined(_POSIX_SYNCHRONIZED_IO) && _POSIX_SYNCHRONIZED_IO > 0
>     if ((fdatasync(fd) < 0) && (EIO == errno)) {
>       return -1;
>     }
> #else
>     if ((fsync(fd) < 0) && (EIO == errno)) {
>       return -1;
>     }
> #endif
> ```
>
> There's some good context in [gbrault/picoc#145](https://github.com/gbrault/picoc/issues/145) about missing `fdatasync` on macOS (TLDR: it's present and can be linked against but probably doesn't do what is expected).
>
> Perhaps another option for us is to disable `fdatasync` on Darwin by patching out HAVE_FDATASYNC checks in the code or patching out the definition of that macro in the configure script.

Thanks, I was just looking at this PR again after your last review to see if it required a different workaround instead of just ignoring it. :P
