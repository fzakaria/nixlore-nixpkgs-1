From: "ettom" <ettom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: switch fails in bastion-host scenario
Date: Thu, 01 May 2025 11:41:29 +0000
Message-ID: <403282.c2844690331@nixpkgs.nixlore.dev>
In-Reply-To: <403282@nixpkgs.nixlore.dev>
References: <403282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403282#issuecomment-2844690331
X-GitHub-Login: ettom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I understand it, the `ssh build_host -- nixos-rebuild-ng switch --target-host target_host` workflow would involve rsyncing over the configuration first. If you don't sync the (potentially large) `.git` directory, the build behaviour isn't the same as with `--build-host --target-host`. If you do, you suffer the cost of the sync (worse if you don't want to persist it on the build server). In any case, it would require a custom deploy script.

>This is why the current approach is preferrable even if it has its known downsides, because it works even if the build and target host doesn't know each other.

As I see it, with `ssh <builder> -- nix copy --to ssh://<target>` + ssh agent forwarding you get the best of both worlds at the cost of a little bit of extra setup. What do you think about supporting both? E.g. via a command line flag to specify that the builder should copy directly to destination (requiring either ssh-agent or it's own keys to be authorized). I could put together a PR if you're not opposed to the idea.
