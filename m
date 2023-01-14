From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking pkg-config provides
Date: Sat, 14 Jan 2023 21:36:23 +0000
Message-ID: <295047.c1988801383@nixpkgs.nixlore.dev>
In-Reply-To: <295047@nixpkgs.nixlore.dev>
References: <295047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295047#issuecomment-1988801383
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a lookup table, but it is very aggressive: It maps names to nixpkgs attribute paths, but those names may either be the name you'd pass to `pkg-config` or the name you'd pass to the linker via `-l`. Consequently, the data would need quite a bit of manual cleaning up. For the curious `libNixName` in `Distribution.Nixpkgs.Haskell.FromCabal.Name` in `cabal2nix`'
