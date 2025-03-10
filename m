From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: backrest
Date: Mon, 10 Mar 2025 17:25:10 +0000
Message-ID: <388168.c2711320421@nixpkgs.nixlore.dev>
In-Reply-To: <388168@nixpkgs.nixlore.dev>
References: <388168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388168#issuecomment-2711320421
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can still repro this with `nix build github:nixos/nixpkgs#backrest --rebuild` or pinning it to the current master with `nix build github:nixos/nixpkgs/2b5ef83a5ce2836f64dc4a51db4e114c6923a942#backrest --rebuild`.

![Image](https://github.com/user-attachments/assets/671945d4-466c-4621-b5e9-2fdedbfcaf95)

However in docker it just builds fine, I'm not sure what's wrong with my environment.
```bash
docker run --rm -it ubuntu:24.04
apt update && apt upgrade -y && apt install -y curl
curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install linux --init none
. /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
nix build github:nixos/nixpkgs/2b5ef83a5ce2836f64dc4a51db4e114c6923a942#backrest --rebuild
```

I'll try to investigate it later.
