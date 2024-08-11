From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: 0.9.0 -> 0.9.1
Date: Sun, 11 Aug 2024 21:26:18 +0000
Message-ID: <333507.c2282894726@nixpkgs.nixlore.dev>
In-Reply-To: <333507@nixpkgs.nixlore.dev>
References: <333507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333507#issuecomment-2282894726
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, building from within the nixpkgs repo worked for me with the usual `nix-build -A stalwart-mail` invocation on main.
I only see the error shown above when doing a nixos-rebuild. 🤔

Another observation I have made is that nixos-rebuild seems to run the cargo builds *twice*, once to build the `mail-server` and `stalwart-cli` binaries, and after that once more for the tests.
I have a hunch that this could be caused by the latter being built in debug mode, yet I haven't checked that.
In any case, this seems to be an opportunity for optimization to me.
