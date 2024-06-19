From: "automaticit-anthonyyen1" <automaticit-anthonyyen1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: makepasswd
Date: Wed, 19 Jun 2024 15:06:37 +0000
Message-ID: <308030.c2178934711@nixpkgs.nixlore.dev>
In-Reply-To: <308030@nixpkgs.nixlore.dev>
References: <308030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308030#issuecomment-2178934711
X-GitHub-Login: automaticit-anthonyyen1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The project looks a bit old. Is there anything special about it compared to `mkpasswd`?

Thank you for the feedback. [``mkpasswd`` in NixPkgs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/mkpasswd/default.nix) is the one I believe that is called the ["Overfeatured front-end to crypt"](https://www.unix.com/man-page/linux/1/mkpasswd/). The command name is overloaded with the project that creates the password-emitting utility you referred to, but I don't see that in NixPkgs (please help correct me here if I missed it). [It is sometimes named ``mkpasswd-expect``](https://www.mankier.com/1/mkpasswd-expect) or [expect_mkpasswd](https://www.unix.com/man-page/debian/1/expect_mkpasswd/) due to its historical origins described in its man page.

The official source of ``mkpasswd-expect`` [are likely buried in a tarball](https://sourceforge.net/projects/tcl/files/Tcl/) off of [the Tcl/Expect project page](https://www.tcl.tk/software/tcltk/download.html), though it looks like [a convenient though very old GitHub mirror is the highest-ranked result when Googling for GitHub-sourceable copies](https://github.com/aeruder/expect/blob/master/example/mkpasswd).

I selected ``makepasswd`` to access its feature to allow specifying specific, custom character sets/ranges that ``mkpasswd-expect`` did not have, so I could hack together [an S3 bucket name generator](https://github.com/automaticit-anthonyyen1/s3-bucket-name-generator) that follows all of AWS' character set rules, to readily disambiguate from the ``mkpasswd-expect`` utility that has a namespace collision with other ``mkpasswd`` command out there.
