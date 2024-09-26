From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: panoramax-cli
Date: Thu, 26 Sep 2024 23:30:43 +0000
Message-ID: <344741.c2378116484@nixpkgs.nixlore.dev>
In-Reply-To: <344741@nixpkgs.nixlore.dev>
References: <344741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344741#issuecomment-2378116484
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bit more complicated to package then I initially thought. First off it requires its own lib `geopic-tag-reader`, which requires `pyexiv2`. `python3Packages.exiv2` isnt it, and packaging the `pyexiv2` I found is annoying because it has a non-standard url so `fetchPypi` doesn't work on it.

Furthermore, for the same lib above, `python3Packages.timezonefinder` is too new, `python3Packages.pytz` and `python3Packages.types-pytz` are also too new.

This one looks a bit beyond my understanding of python packaging in Nix. I have no idea what's acceptable here and what isnt.
