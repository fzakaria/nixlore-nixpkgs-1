From: "arcuru" <arcuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: retext 8.1.0
Date: Wed, 26 Mar 2025 19:29:00 +0000
Message-ID: <393373.c2755540554@nixpkgs.nixlore.dev>
In-Reply-To: <393373@nixpkgs.nixlore.dev>
References: <393373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393373#issuecomment-2755540554
X-GitHub-Login: arcuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found it. It's a case-sensitivity issue on the subsituteInPlace call. PR incoming.

`substituteStream() in derivation retext-8.1.0: ERROR: pattern Exec=ReText-8.1.0.data/scripts/retext\ %F doesn't match anything in file '/nix/store/4p9wy12cw5p5r61g9qvchjfi1xqvs4wb-retext-8.1.0/share/applications/me.mitya57.ReText.desktop'`

The pattern needs to be `retext` and not `ReText`at https://github.com/NixOS/nixpkgs/blob/e26cdb6436441bc4dbbedec38e09dce9bd61a2ec/pkgs/applications/editors/retext/default.nix#L81
