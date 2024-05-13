From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emacs: use full path in EDITOR environment variable
Date: Mon, 13 May 2024 13:24:27 +0000
Message-ID: <311157.r2052698188@nixpkgs.nixlore.dev>
In-Reply-To: <311157@nixpkgs.nixlore.dev>
References: <311157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311157#pullrequestreview-2052698188
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm not convinced this is a good idea as this breaks the principle of least surprise. When I run `nix-shell -p emacs -I nixpkgs=...`, I'd expect any command using `$EDITOR` to use the emacs from the Nix shell.

`nix-shell --pure --keep EDITOR` is a contrived example and I'd actually expect it to behave exactly the way it does right now. If your `$PATH` is broken, that's not a problem that the system-wide env var config should need to solve.

Could you point to an actual issue which would be solved by this?
