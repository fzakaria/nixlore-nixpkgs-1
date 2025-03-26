From: "za3k" <za3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qr-backup: init at 1.1.4
Date: Wed, 26 Mar 2025 01:51:07 +0000
Message-ID: <392426.c2753040277@nixpkgs.nixlore.dev>
In-Reply-To: <392426@nixpkgs.nixlore.dev>
References: <392426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392426#issuecomment-2753040277
X-GitHub-Login: za3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > #ghostscript # FIXME - listed upstream but don't know what needs it yet
> > 
> > 
> > ghostscript is needed by 'convert' and 'zbarimg' to read PDFs.
> > In turn, that's needed by qr-backup for restore, or for backups with --no-skip-checks (the default)
> 
> Hmm, if it’s purely a transitive dependency, it shouldn’t need to be listed in the `qr-backup` package for Nixpkgs.

Yeah, but it's a transitive *optional* dependency, which is non-optional for qr-backup, so it should be listed. 

`imagemagickBig` is exactly what we'd want, sounds perfect.
