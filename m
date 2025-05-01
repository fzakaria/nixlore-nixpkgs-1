From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: switch fails in bastion-host scenario
Date: Thu, 01 May 2025 11:16:10 +0000
Message-ID: <403282.c2844663519@nixpkgs.nixlore.dev>
In-Reply-To: <403282@nixpkgs.nixlore.dev>
References: <403282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403282#issuecomment-2844663519
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I talked more about this scenarios here: https://discourse.nixos.org/t/nixos-rebuild-ng-a-nixos-rebuild-rewrite/55606/27?u=k0kada and https://discourse.nixos.org/t/nixos-rebuild-ng-a-nixos-rebuild-rewrite/55606/29?u=k0kada.

So in my opinion the current behavior is more desirable for the majority of the users since this avoid double copying (once from build to local, than to local to target). For the particular bastion host case, yes, I theoritized that this would break this case, but it should still work if you use `ssh build_host -- nixos-rebuild-ng switch --target-host target_host`, and in this it is even better than the old behavior from `nixos-rebuild` since it again avoids double copying.

We still implement the old behavior as fallback for Nix 2.3 (since it doesn't have `nix copy`). I could add a environment variable to force the old behavior, but I want to eventually remove it once Nix 2.3 is removed from `nixpkgs` completely. But we can also keep it indefinitely, it is just that we need to be explicit that it has its downsides.
