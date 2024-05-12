From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qtile: add finalPackage option
Date: Sun, 12 May 2024 13:48:38 +0000
Message-ID: <307011.c2106253254@nixpkgs.nixlore.dev>
In-Reply-To: <307011@nixpkgs.nixlore.dev>
References: <307011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307011#issuecomment-2106253254
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slightly out of scope of this PR but why is this module just using a hard coded `pkgs.python3`?
Shouldn't this be inherited from the `cfg.package`?
seems like an easy solution too, add a passthru attribute to the qtile package which exports the `python` package set being used by qtile and then use that in the module for wrapping qtile, that would stop version incompatibilities
