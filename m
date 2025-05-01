From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: switch fails in bastion-host scenario
Date: Thu, 01 May 2025 11:55:20 +0000
Message-ID: <403282.c2844704894@nixpkgs.nixlore.dev>
In-Reply-To: <403282@nixpkgs.nixlore.dev>
References: <403282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403282#issuecomment-2844704894
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Old approach (from nixos-rebuild): we call nix-copy-closure --from build_host and nix-copy-closure --to target_host. This will do a double copying (once to the build host to local host, and from local host to target host). This behavior is still available in nixos-rebuild-ng as a fallback for Nix 2.3, and we could expose it as a environment variable or something if desired. It works as long either --build-host or --target-host works (that is what most users expect)

Actually, I am wrong. The approach from `nixos-rebuild` is pretty much what you described, I was misremembering. I did implement this behavior as a fallback when `config.nix.package = pkgs.nix_2_3` is set in `nixos-rebuild-ng`, but this is a new behavior.

> As I understand it, the `ssh build_host -- nixos-rebuild-ng switch --target-host target_host` workflow would involve rsyncing over the configuration first. If you don't sync the (potentially large) `.git` directory, the build behaviour isn't the same as with `--build-host --target-host`. If you do, you suffer the cost of the sync (worse if you don't want to persist it on the build server). In any case, it would require a custom deploy script.

Yes, that is true, but you don't need to copy the whole `.git` directory, just the derivation.

> As I see it, with `ssh <builder> -- nix copy --to ssh://<target>` + ssh agent forwarding you get the best of both worlds at the cost of a little bit of extra setup.

Yes, it definitely is the most efficient method.

> What do you think about supporting both? E.g. via a command line flag to specify that the builder should copy directly to destination (requiring either ssh-agent or it's own keys to be authorized). I could put together a PR if you're not opposed to the idea.

Not opposed to it, if you can open a PR it would be great. Just let's make sure to document this properly and not be the default behavior (the behavior from `nixos-rebuild` is not documented so I found it puzzling why `--build-host` / `--target-host` didn't work when used together, but worked when used separately, until I read the code; this is why I changed the behavior in `nixos-rebuild-ng`).
