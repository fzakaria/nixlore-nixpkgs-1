From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docbook2x: add `opensp` to `nativeBuildInputs`
Date: Thu, 12 Jun 2025 16:21:52 +0000
Message-ID: <412736.c2967471858@nixpkgs.nixlore.dev>
In-Reply-To: <412736@nixpkgs.nixlore.dev>
References: <412736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412736#issuecomment-2967471858
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also been affected by this, thanks for the diagnosis! But this fix isn't correct, `opensp` is already present as a normal dependency (`buildInputs`) and that is the correct type. Adding it as a native dependency (`nativeBuildInputs`) would break cross compilation. Instead let's revert #358347/#400315 since the package is clearly not ready for strict dependencies, or do a proper fix (I don't know enough autotools or nixpkgs to know what a proper fix would be... looking at [the documentation](https://www.gnu.org/software/autoconf/manual/autoconf-2.68/html_node/Generic-Programs.html) doesn't help because nixpkgs does things differently..)
