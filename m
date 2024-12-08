From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos-rebuild-ng: improve documentation
Date: Sun, 08 Dec 2024 12:29:14 +0000
Message-ID: <361750.c2525734741@nixpkgs.nixlore.dev>
In-Reply-To: <361750@nixpkgs.nixlore.dev>
References: <361750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361750#issuecomment-2525734741
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which is not what I expected and will fail since my host bob does not know how to ssh to itself.

BTW, this does seem to suggest that the current behavior of SSH'ing to the build host to copy the resulting derivation to target host is probably a bad one (but again, something we are duplicating from `nixos-rebuild`). I think a better solution would be to copy from build host to eval host (i.e.: the host running `nixos-rebuild-ng` command) to the target host.

Yes, this would mean the copy would take twice as long and would need additional space in the eval host to host the build, but it would also mean that this would work correctly in this case and others where you e.g.: `--target-host alice --build-host bob`, where `alice` and `bob` are alias available only in the eval host SSH's config.

Edit: just for reference that I don't forget it in future, but while `nix-copy-closure` doesn't support `--to alice --from bob`, `nix copy` does. So I think just switching to the new command should fix everything.
