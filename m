From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] noBrokenSymlinks: check for unreadable symlinks
Date: Thu, 27 Feb 2025 20:08:32 +0000
Message-ID: <380683.c2689005606@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683#issuecomment-2689005606
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this look right? I couldn't find any other example of using `meta.badPlatforms` on tests. I did see some `meta.broken`s in `pkgs/test/cc-wrapper/hardening.nix`, so as long as everything is using `lib.meta.availableOn` or something else like that, I guess `meta.badPlatforms` should work too. Not entirely clear on how to test it though. It looks like the `cc-wrapper` tests have a `supported` test derivation that pulls in just the non-broken tests in that group as dependencies. Do I need to add something similar for `no-broken-symlinks`?
