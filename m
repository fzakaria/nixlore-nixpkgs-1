From: "AlexeyMatskevich" <AlexeyMatskevich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia-container-toolkit: enable CDI in docker settings
Date: Thu, 25 Jul 2024 21:54:53 +0000
Message-ID: <306337.c2251462194@nixpkgs.nixlore.dev>
In-Reply-To: <306337@nixpkgs.nixlore.dev>
References: <306337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306337#issuecomment-2251462194
X-GitHub-Login: AlexeyMatskevich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the some problem, but solution don't work for me, any idea?
```bash
[amourlive@nixos:~]$ nix-shell -p jq

[nix-shell:~]$  jq '.kind' /var/run/cdi/nvidia-container-toolkit.json
"nvidia.com/gpu"

[nix-shell:~]$ jq '.devices[].name' /var/run/cdi/nvidia-container-toolkit.json
"0"
"all"

[nix-shell:~]$ docker run --rm --device=nvidia.com/gpu=all -it ubuntu:latest /usr/bin/nvidia-smi
docker: nvidia.com/gpu=all is not an absolute path.
See 'docker run --help'.
```
