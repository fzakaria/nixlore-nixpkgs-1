From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia-podman: contaminates PATH with a fake "docker" executable; breaks docker-compose
Date: Wed, 06 Mar 2024 21:45:05 +0000
Message-ID: <293857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293857
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I've had errors such as 
```
$ docker compose
No help topic for 'compose'
$ docker-compose 
...works
```
I thought it was this https://stackoverflow.com/questions/66514436/difference-between-docker-compose-and-docker-compose when I found about it but that was a red herring, nixpkgs spelunking showed we have been using the go extension for a while now.

Investigating further, I realized that it was because I had the nvidia-podman program installed, which contains a `docker` executable serge that is nothing like pkgs.docker. This is confusing and I suppose a mistake. Can we rename it to something else ?
cc @SomeoneSerge 

On nixos-unstable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293857
