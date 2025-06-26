From: "JackGrahn" <JackGrahn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: amdgpu still broken on 20250621
Date: Thu, 26 Jun 2025 16:14:53 +0000
Message-ID: <419838.c3009030062@nixpkgs.nixlore.dev>
In-Reply-To: <419838@nixpkgs.nixlore.dev>
References: <419838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419838#issuecomment-3009030062
X-GitHub-Login: JackGrahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > It should apparently be fixed with https://gitlab.com/kernel-firmware/linux-firmware/-/commit/cbbce56d6dcc1ec8fb485dfb92c68cb9acd51410 according to https://gitlab.freedesktop.org/drm/amd/-/issues/4348
> > > I will test it.
> > 
> > 
> > I can report that cbbce56 indeed works. Overlay:
> > ```
> > (self: super: {
> >   linux-firmware = super.linux-firmware.overrideAttrs (old: rec {
> >     pname = "linux-firmware";
> >     version = "20250625";
> >     src = super.fetchFromGitLab {
> >       owner = "kernel-firmware";
> >       repo = "linux-firmware";
> >       rev = "cbbce56d6dcc1ec8fb485dfb92c68cb9acd51410";
> >       hash = "sha256-7XN2g4cnHLnICs/ynt8dCpTJbbBkbOdtRm3by/XrDps=";
> >     };
> >   });
> > })
> > ```
> 
> This also fixed all issues for me ( 9070XT )

Fixed with 9060XT too
