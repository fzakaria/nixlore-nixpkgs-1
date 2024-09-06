From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: 1.25.0 -> 1.28.0
Date: Fri, 06 Sep 2024 01:04:55 +0000
Message-ID: <339769.c2332984896@nixpkgs.nixlore.dev>
In-Reply-To: <339769@nixpkgs.nixlore.dev>
References: <339769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339769#issuecomment-2332984896
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, so it fails on my, your and for ofborg's linux machine, but it works on darwin and docker with a linux host using an ubuntu image.
To reproduce the successful build on docker:
```bash
docker run --rm -it ubuntu:24.04
apt update && apt upgrade -y && apt install -y curl
curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install linux --init none
. /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
nix build github:gepbird/nixpkgs/bruno-1.27.0-no-rollup-patch#bruno
```
I may look into sandboxing or create a smaller repo to reproduce the issue soon.
For now I'm adding back the rollup downgrade patch.
