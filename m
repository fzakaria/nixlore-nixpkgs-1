From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rundeck-cli: replace `jdk` with `jre11_minimal_headless`
Date: Thu, 03 Jul 2025 18:16:16 +0000
Message-ID: <422077.c3033149173@nixpkgs.nixlore.dev>
In-Reply-To: <422077@nixpkgs.nixlore.dev>
References: <422077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422077#issuecomment-3033149173
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```
> >  - Attribute `pkgs.jre11_minimal` is a new top-level package using `pkgs.callPackage ./pkgs/development/compilers/openjdk/jre.nix { /* ... */ }`.
> >   Please define it in pkgs/by-name/jr/jre11_minimal/package.nix instead.
> >   See `pkgs/by-name/README.md` for more details.
> >   Since the second `callPackage` argument is not `{ }`, the manual `callPackage` in pkgs/top-level/all-packages.nix is still needed.
> > 
> > This PR introduces additional instances of discouraged patterns as listed above. Merging is discouraged but would not break the base branch.
> > error: Cannot build '/nix/store/n85nmxdi49kxdf1kwnag8v9j8j67p3kf-nixpkgs-vet.drv'.
> >        Reason: builder failed with exit code 1.
> >        Output paths:
> >          /nix/store/dd0iw091h51r6dfa5bsx514p4qjaa007-nixpkgs-vet
> >        Last 6 log lines:
> >        > - Attribute `pkgs.jre11_minimal` is a new top-level package using `pkgs.callPackage ./pkgs/development/compilers/openjdk/jre.nix { /* ... */ }`.
> >        >   Please define it in pkgs/by-name/jr/jre11_minimal/package.nix instead.
> >        >   See `pkgs/by-name/README.md` for more details.
> >        >   Since the second `callPackage` argument is not `{ }`, the manual `callPackage` in pkgs/top-level/all-packages.nix is still needed.
> >        >
> >        > This PR introduces additional instances of discouraged patterns as listed above. Merging is discouraged but would not break the base branch.
> >        For full logs, run:
> >          nix log /nix/store/n85nmxdi49kxdf1kwnag8v9j8j67p3kf-nixpkgs-vet.drv
> > ```
> 
> I don't think there's a better alternative for that. All the other `jreXX_minimal` are defined in `all-packages.nix`, I added it there. I don't see myself adding it in `pkgs/by-name`.

Yes, makes sense.
