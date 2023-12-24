From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: fix hint allowNonSourcePredicate for python packages
Date: Sun, 24 Dec 2023 21:51:00 +0000
Message-ID: <273449.c1868599342@nixpkgs.nixlore.dev>
In-Reply-To: <273449@nixpkgs.nixlore.dev>
References: <273449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273449#issuecomment-1868599342
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes that's irritating. Feels it would be nicer to keep it suggesting `lib.getName`  because it seems people would usually want to allow-list e.g. `home-assistant-chip-core` rather than `python3.11-home-assistant-chip-core-2023.10.2` which makes it version-specific. But it's probably tricky to get the package's "final" name at this point in the evaluation (`mkDerivation` not having been able to do its thing). Wonder if we could pull the `attrs`' `pname` instead in line 173?
