From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: re-export missing builtins in lib
Date: Wed, 23 Apr 2025 13:09:12 +0000
Message-ID: <398857.c2824248076@nixpkgs.nixlore.dev>
In-Reply-To: <398857@nixpkgs.nixlore.dev>
References: <398857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398857#issuecomment-2824248076
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, this PR is a temporary solution since `builtins` can change and could vary from version to version.

My original intention for this issue is to make `nixpkgs.lib`'s use easier outside the scope of nixpkgs and to restrict usages of `builtins` throughout nixpkgs except for functions in library implementation ([context](https://github.com/NixOS/nixpkgs/issues/369215#issuecomment-2657886915)).

To address this, making an allowed or banned list of builtin functions (manifest 😉) and saving that along with [minver](https://github.com/NixOS/nixpkgs/blob/master/lib/minver.nix) seems to be more plausible.
