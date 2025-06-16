From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: Deadlock when building
Date: Mon, 16 Jun 2025 19:16:12 +0000
Message-ID: <417303.c2977798310@nixpkgs.nixlore.dev>
In-Reply-To: <417303@nixpkgs.nixlore.dev>
References: <417303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417303#issuecomment-2977798310
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a deadlock, this was just building `nixos-rebuild-ng` to re-exec and taking a while (and to be clear, it probably took a while because you are using a dirty tree and it was copying everything to nix store).

The only reason switching back to `nixos-rebuild` worked fine is because it eventually built and put the result in your nix store. And the proof is because it is very likely `nixos-rebuild` re-exec'd to `nixos-rebuild-ng` since you didn't explicitly opt-out to `nixos-rebuild` using `system.rebuild.enableNg = false`.
