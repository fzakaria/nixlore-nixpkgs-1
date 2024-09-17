From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Tue, 17 Sep 2024 16:12:55 +0000
Message-ID: <342365.r2310205751@nixpkgs.nixlore.dev>
In-Reply-To: <342365@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#pullrequestreview-2310205751
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed elsewhere, I've previously tried getting a package together for this, but this is one of those applications that don't play particularly nicely with NixOS. The game assets are deliberately mutable, and the concept of "version" is muddy.

Upstream also very strongly suggested that third party builds will just cause headaches and that we should instead suggest using `nix-ld` with their published binaries, which works just fine. My build primarily exists because I wanted to make some downstream changes.

I think we may want to just wrap that binary in an fhs env with a little script to start it in a appropriate xdg base dir.
