From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Fri, 02 Feb 2024 19:40:24 +0000
Message-ID: <270727.c1924566119@nixpkgs.nixlore.dev>
In-Reply-To: <270727@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#issuecomment-1924566119
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > @nyabinary @oluceps you're errors both stem from some third party dependency hooking into the `activationScripts`, expecting the `users` script to exist. This then of course fails. The third party tools need to interoperate with the new perlless mechanisms to work.
> > >
> > >
> > > What about this one? This happens when I enable `system.etc.overlay.enable` (also on that topic what does making the etc overlay immutable offer, what benefits and drawbacks?
> > > ```
> > > warning: Git tree '/etc/nixos' is dirty
> > > building the system configuration...
> > > warning: Git tree '/etc/nixos' is dirty
> > > error: builder for '/nix/store/y6z4q64j3pmrbrgdd2v6h5mm59knrd8d-etc-lowerdir.drv' failed with exit code 1;
> > >        last 1 log lines:
> > >        > cp: cannot stat '/etc/zoneinfo/America/New_York': No such file or directory
> > >        For full logs, run 'nix log /nix/store/y6z4q64j3pmrbrgdd2v6h5mm59knrd8d-etc-lowerdir.drv'.
> > > warning: killing stray builder process 368527 (bash -e /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh)...
> > > error: 1 dependencies of derivation '/nix/store/g1fdfsym5m5db66bc4wn5li5yllwfdlv-nixos-system-nyan-24.05.20240125.ae5c332.drv' failed to build
> > > ```
> >
> >
> > Failing to find the New York time zone in the sandbox for some reason. Any solutions?
>
> It looks like that path comes directly from `environment.etc."<something>".source`, so the question becomes why that would be configured that way. But in the builder there is pretty much only `/nix/store` and `/build`, no other directories will be visible.
>
> EDIT:
>
> https://github.com/NixOS/nixpkgs/blob/237e77803ea0f34707b154dafcd2f8a47e54798f/nixos/modules/config/locale.nix#L88-L89
>
> What is `mode = "direct-symlink"` supposed to indicate, this looks like it involves some very old code.

Interesting so it comes from the locale module, also no idea what direct-symlink is trying to indicate, maybe ask one of the maintainers?
