From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: switch fails in bastion-host scenario
Date: Thu, 01 May 2025 11:24:18 +0000
Message-ID: <403282.c2844672418@nixpkgs.nixlore.dev>
In-Reply-To: <403282@nixpkgs.nixlore.dev>
References: <403282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403282#issuecomment-2844672418
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A better approach would to be to do this: `ssh <builder> -- nix copy --to ssh://<target>`.

Keep in mind that this approach only works if you have SSH Forward Agent or build host has the keys to target host, and this case is already covered by `ssh build_host -- nixos-rebuild-ng switch --target-host target_host`.

This is why the current approach is preferrable even if it has its known downsides, because it works even if the build and target host doesn't know each other.
