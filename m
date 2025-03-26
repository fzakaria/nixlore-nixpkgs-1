From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qr-backup: init at 1.1.4
Date: Wed, 26 Mar 2025 01:15:33 +0000
Message-ID: <392426.c2752959208@nixpkgs.nixlore.dev>
In-Reply-To: <392426@nixpkgs.nixlore.dev>
References: <392426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392426#issuecomment-2752959208
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > #ghostscript # FIXME - listed upstream but don't know what needs it yet
> 
> ghostscript is needed by 'convert' and 'zbarimg' to read PDFs.
> In turn, that's needed by qr-backup for restore, or for backups with --no-skip-checks (the default)

Hmm, if it’s purely a transitive dependency, it shouldn’t need to be listed in the `qr-backup` package for Nixpkgs.

It seems like [`imagemagick` in Nixpkgs has an _optional_ `ghostscript` dependency, which defaults to false][1].

[`zbar` then depends on `imagemagickBig`][2], but not on `ghostscript` directly.

~~I haven’t found where `imagemagickBig` is defined yet~~—it’s possible that variant comes with ghostscript enabled.

Update: [found it][3]; turns out `imagemagickBig` is exactly `imagemagick` with ghostscript enabled.
So we shouldn’t need `ghostscript` as I don’t believe we’re calling it directly anywhere.

[1]: https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/applications/graphics/ImageMagick/default.nix#L12
[2]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/graphics/zbar/default.nix#L6
[3]: https://github.com/NixOS/nixpkgs/blob/f0946fa5f1fb876a9dc2e1850d9d3a4e3f914092/pkgs/top-level/all-packages.nix#L14557-L14559
