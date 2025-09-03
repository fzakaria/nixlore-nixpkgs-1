From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tenacity: 9.1.2 -> 9.1.4
Date: Wed, 03 Sep 2025 05:20:02 +0000
Message-ID: <403127.c3247721952@nixpkgs.nixlore.dev>
In-Reply-To: <403127@nixpkgs.nixlore.dev>
References: <403127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403127#issuecomment-3247721952
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's odd. There are 3 changes here, essentially:

- Changes to `meta`, these should not influence the build whatsoever.
- Changes to Python version, minimum changed from 3.6 to 3.9 (to reflect upstream), this should also make no difference.
- Fetch from GitHub instead of PyPI. This is the likely culprit.

I'll have a look when I find the time, but it seems like the source tarball published to PyPI might be different than the sources published to GitHub? Or else I'm not sure what could be causing downstream dependencies to break. Maybe they have a custom publish script or something, will need to have a look.

Alternatively, I could separate the fetch-from-github changes from the rest to have the safe bits merged and then continue to work on the GitHub-build, if you prefer that way. If not I'll just hold on to this PR a bit more.

Thanks for the review! (I should have re-run the build myself, sorry.)
