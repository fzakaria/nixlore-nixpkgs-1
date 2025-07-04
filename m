From: "Kernald" <Kernald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] openbao: 2.2.2 -> 2.3.1
Date: Fri, 04 Jul 2025 06:40:36 +0000
Message-ID: <420477.c3034711529@nixpkgs.nixlore.dev>
In-Reply-To: <420477@nixpkgs.nixlore.dev>
References: <420477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420477#issuecomment-3034711529
X-GitHub-Login: Kernald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't dug much into it yet, but I believe this breaks on Darwin, which uses Go 1.24.3 in the branch `nixos-25.05` today but `openbao` requires 1.24.4 to build following this PR.

Edit: facing the same issue on NixOS as well, I'll dig a bit more to see if I have anything overriding the Go version, but I don't believe I do.

Edit 2: I don't - but somehow the Go backport isn't on `nixos-25.05` just yet. Same thing happened on Hydra a few days ago: https://hydra.nixos.org/build/301318489 but has since been fixed: https://hydra.nixos.org/build/301467992 - so I guess it's just a matter of days now.
