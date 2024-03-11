From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "stdenv: log build hooks as they run"
Date: Mon, 11 Mar 2024 00:15:05 +0000
Message-ID: <294625.c1987427329@nixpkgs.nixlore.dev>
In-Reply-To: <294625@nixpkgs.nixlore.dev>
References: <294625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294625#issuecomment-1987427329
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> agree. this is a good change and should make its way back in. looking at it yesterday, perhaps just logging to stderr when NIX_DEBUG is > 0 is sufficient.

we actually noticed there's extra message types we can send to NIX_LOG_FD, which will ostensibly appear on higher verbosity levels of nix itself, get saved properly, as well as not invalidate derivations when changed. we've not tried it yet but we did find the nix-side code for such a thing. this would probably be the ideal situation, to decouple print verbosity from build configuration.
