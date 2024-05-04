From: "teatwig" <teatwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cve-util-bin: restructure build inputs
Date: Sat, 04 May 2024 10:38:14 +0000
Message-ID: <309019.c2094114055@nixpkgs.nixlore.dev>
In-Reply-To: <309019@nixpkgs.nixlore.dev>
References: <309019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309019#issuecomment-2094114055
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the `pip` runtime dependency I'm a bit unsure why it was added in the first place.
The program has a bunch of other general runtime dependencies: https://cve-bin-tool.readthedocs.io/en/latest/MANUAL.html#installing
I'd prefer either removing `pip` and expecting the user to have it installed when scanning python modules, or adding all the other dependencies as well so extracting archives works out of the box.

Similar thing for `reportlab` which is optional upstream because of known CVEs.
