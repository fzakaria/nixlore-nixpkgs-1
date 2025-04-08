From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eval check not catching certain eval errors
Date: Tue, 08 Apr 2025 18:33:59 +0000
Message-ID: <397184.c2787346148@nixpkgs.nixlore.dev>
In-Reply-To: <397184@nixpkgs.nixlore.dev>
References: <397184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397184#issuecomment-2787346148
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! OK, I see the issue now: if I add a working attrpath to the sets to eval, `nix-env` *does* show it (so scratch the first point above).

So... I guess the real issue is that we *don't* check that `nix-env`'s output contains all the attrpaths we requested? (Which again makes me curious: what eval errors was our current check ever catching? Was this intentional? :))
