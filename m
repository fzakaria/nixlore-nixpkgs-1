From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: switch fails in bastion-host scenario
Date: Thu, 01 May 2025 11:30:41 +0000
Message-ID: <403282.c2844678897@nixpkgs.nixlore.dev>
In-Reply-To: <403282@nixpkgs.nixlore.dev>
References: <403282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403282#issuecomment-2844678897
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So a TL;DR:

- Old approach (from `nixos-rebuild`): we call `nix-copy-closure --from build_host` and `nix-copy-closure --to target_host`. This will do a double copying (once to the build host to local host, and from local host to target host). This behavior is still available in `nixos-rebuild-ng` as a fallback for Nix 2.3, and we could expose it as a environment variable or something if desired. It works as long either `--build-host` or `--target-host` works (that is what most users expect)
- New approach (the default from `nixos-rebuild-ng`): we call `nix copy --from build_host --to target_host`. Avoids double copying, but will use the network from the local host to do the copying. It is sub-optiomal considering that like you said, network from the local host can be bad (e.g.: Wi-Fi with crappy drivers), but `--use-substituters` kind mitigate this issue, and more importantly, it works as long either `--build-host` or `--target-host` works like the old apparoch
- @ettom approach: we call `ssh <builder> -- nix copy --to ssh://<target>`, but this only works if `builder` and `target` can talk, that is not always true (so this would be a breaking change in behavior). You can also easily replicate this with `ssh build_host -- nixos-rebuild-ng switch --target-host target_host`, so unless there is something I am missing here I would prefer to keep the current approach
