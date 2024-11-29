From: "yellowhat" <yellowhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-disk-image.nix: `cannot initialize fsdev 'sa'`
Date: Fri, 29 Nov 2024 13:19:39 +0000
Message-ID: <359782.c2507807806@nixpkgs.nixlore.dev>
In-Reply-To: <359782@nixpkgs.nixlore.dev>
References: <359782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359782#issuecomment-2507807806
X-GitHub-Login: yellowhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not get it, I am running:

```bash
args=(
    --interactive
    --tty
    --rm
    --device /dev/kvm
    --volume "${PWD}:/data:z"
    --workdir /data
)
podman run "${args[@]}" docker.io/nixos/nix:latest

nix --extra-experimental-features "flakes nix-command" build .#nixosConfigurations.qcow2.config.system.build.qcow2 --print-build-logs
```

and exactly the same `flake.nix` that you posted.

I have been running in this way in the last 8 months almost daily.
