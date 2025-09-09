From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Tue, 09 Sep 2025 07:08:55 +0000
Message-ID: <293498.c3269193999@nixpkgs.nixlore.dev>
In-Reply-To: <293498@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#issuecomment-3269193999
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really like this approach and have started to try and write some nixos tests based on this pull request #441396 to

a. better understand how this would work and
b. allow us to ensure that further evolutions of this feature do not break existing packages.

This seems especially relevant to me, as `installBinaryPackage` tries to guess what actions are required to install a given binary package, which I suspect we will only be able to make work in about 90 to 98 % of cases.

Still, more is probably not required to make binary installers on macOS / Darwin much easier to create and maintain.

Some further developments I would like:
- AppCast support for automated updates using an update script to ease the maintenance burden
- Some Documentation on how this is supposed to be evolved, how much complications we want to absorb into the guessing script and at what point we draw the line and direct people to using `mkDerivation` again.
- More documentation on how this works.

All of these should probably happen in their own pull request later on, perhaps except the docs on. how we want this to evolve.
