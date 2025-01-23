From: "liammcdermott" <liammcdermott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/build-support/php/builders/v2: copy installer-paths to the output
Date: Thu, 23 Jan 2025 16:10:32 +0000
Message-ID: <375311.c2610251888@nixpkgs.nixlore.dev>
In-Reply-To: <375311@nixpkgs.nixlore.dev>
References: <375311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375311#issuecomment-2610251888
X-GitHub-Login: liammcdermott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is this supposed to be taken in account by the `composer/installers` plugin? Are we ignoring it somehow?
> 
> It installs to the build directory, not the output, so we do need to copy all packages to the output

Yeah, it's basically doing the same thing as this [existing code that copies the contents of `vendor` into `$out`](https://github.com/NixOS/nixpkgs/pull/375311/files#diff-46c1968dfc7464095069c9e93e963ae59edf2374ef6435c2948ee6645c6a4c18R98).

Sorry for the naive question, but are `web/{modules,themes,profiles}/contrib` included in the calculation of the vendor hash Nix uses to ensure the build is reproducible?

Edit: Maybe they don't need to be, if the modules are installed into `vendor` as well as those directories?
