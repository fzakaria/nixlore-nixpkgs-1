From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] noBrokenSymlinks: check for unreadable symlinks
Date: Wed, 26 Feb 2025 18:57:31 +0000
Message-ID: <380683.c2685929016@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683#issuecomment-2685929016
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any point in even having the `pass` one on Linux? There can never be unreadable symlinks to ignore there, so there's not much for it to test. I guess it at least confirms that the hook isn't breaking things just by being there, though…

Also, for the combined `broken-symlinks` tests: The current versions in Nixpkgs test the case of having both dangling and reflexive symlinks in the same build, and work on both platforms. I had added a third, unreadable link into that test case. What should I do about the `pass` versions on non-Linux systems? Should I mark them broken like the unreadable-only ones? Simplify them back to just dangling+reflexive on those platforms, so it can at least do as much testing as it does now? Leave them as just dangling+reflexive everywhere and not worry about unreadables for the combo test?

Sorry for all the questions - I just really want to make sure I'm doing this right, since I'm changing a fairly major component of Nixpkgs.
