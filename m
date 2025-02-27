From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] noBrokenSymlinks: check for unreadable symlinks
Date: Thu, 27 Feb 2025 02:42:43 +0000
Message-ID: <380683.c2686712185@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683#issuecomment-2686712185
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries! Happy to try to answer them :)

To correct something I wrote earlier -- instead of marking a test as broken, we should instead be populating `meta.badPlatforms`. So for instance, if you have a negative test case where you make an unreadable symlink and expect it to fail, you would set `meta.badPlatforms = platforms.linux`.

I'd say keep the `pass` test for Linux just to make sure the hook isn't breaking in some scary way.

For the combined tests, rather than adding the unreadable symlink to them, I'd recommend making a new combined test which includes the unreadable symlink and setting `meta.badPlatforms = platforms.linux` -- that way, the current combined tests stay unchanged and non-linux systems have a new test.

Does that help?
