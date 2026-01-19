From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: 0.107.57 -> 0.107.61
Date: Mon, 19 Jan 2026 20:55:23 +0000
Message-ID: <393454.c3770093877@nixpkgs.nixlore.dev>
In-Reply-To: <393454@nixpkgs.nixlore.dev>
References: <393454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393454#issuecomment-3770093877
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhoriguchi I have the same issues when running the update script of the `hytale-launcher` in the PR https://github.com/NixOS/nixpkgs/pull/479368.
There the solution was to set the following:

```bash
#!/usr/bin/env nix-shell
#!nix-shell --pure -I nixpkgs=. -i bash -p bash curl cacert jq nix nix-prefetch common-updater-scripts
```

together with:
```bash
nix-prefetch -I nixpkgs=. --quiet fetchzip --url [...]
```

This is a workaround for https://github.com/msteen/nix-prefetch/issues/35; at least for update scripts in nixpkgs.

The reason why it does not run on my machine is that the update script is either not pure or `--pure` with `--keep NIX_PATH`.
The NIX_PATH on my machine is `nixpkgs=flake:nixpkgs` and that is why the update script failed on my machine.
