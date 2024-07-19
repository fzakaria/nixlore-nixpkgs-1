From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: only generate shell completions if possible
Date: Fri, 19 Jul 2024 12:06:02 +0000
Message-ID: <328029.c2238999387@nixpkgs.nixlore.dev>
In-Reply-To: <328029@nixpkgs.nixlore.dev>
References: <328029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328029#issuecomment-2238999387
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(double-post, just making sure it's not skimmed over if I edited it into the previous message)

The exact call would be
```
${stdenv.hostPlatform.emulator buildPackages} -0 tailscale $out/bin/.tailscaled-wrapped
```

- `tailscale` -> `tailscaled`, because we only wrap the latter
- `tailscaled` cares about `argv0` for its argument handling, so override it to what it expects

Gives me properly-generated completions (I assume, not sure how to understand them exactly):
```
↪ ll /nix/store/l98hyjsmgk0ipc6qpm0az9vnav2ggxrz-tailscale-aarch64-unknown-linux-gnu-1.70.0/share/bash-completion/completions/tailscale.bash
-r--r--r-- 1 root root 9,9K Jan  1  1970 /nix/store/l98hyjsmgk0ipc6qpm0az9vnav2ggxrz-tailscale-aarch64-unknown-linux-gnu-1.70.0/share/bash-completion/completions/tailscale.bash
```
