From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `perlPackages.ImageMagick` - version/test mismatch with main `imagemagick` package
Date: Wed, 08 Jan 2025 17:49:43 +0000
Message-ID: <371857.c2578277619@nixpkgs.nixlore.dev>
In-Reply-To: <371857@nixpkgs.nixlore.dev>
References: <371857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371857#issuecomment-2578277619
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I was also worried about the configureFlags. I'm not a Perl build expert, but it seemed to me that the only flags that influence build of the Perl module are the path of the Perl interpreter and the C compiler path. The perl path is detected correctly, if run with `--with-perl`. I'm not sure about the C compiler, but I guess that if it's not set properly, nothing would work.

And the sed is IMHO not needed. It was added 8 years ago in commit 73f1f5eb3969743fe459e7cc36cfb766c7f5318a. I believe that if `imagemagick` is in `buildInputs`, then nixpkgs CC wrapper automatically adds correct `-I` arguments to to every compiler invocation.
