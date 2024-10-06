From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.7.0.4312 -> 2024.8.5191
Date: Sun, 06 Oct 2024 20:57:10 +0000
Message-ID: <344875.c2395582629@nixpkgs.nixlore.dev>
In-Reply-To: <344875@nixpkgs.nixlore.dev>
References: <344875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344875#issuecomment-2395582629
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm I'm getting a blank window here... I get the hamburger menu and the options seem to work but the main panel is empty.
Repro:

```
xhost +

docker run --rm -it \
  -v /tmp/.X11-unix:/tmp/.X11-unix \
  -e DISPLAY=:0 \
  -e NIXPKGS_ALLOW_UNFREE=1 \
  nixpkgs/nix-flakes@sha256:2681a15d8db017225cee5890436f8e1b7f56530d636eaabc1d94e0e11cda7e01

nix run --impure github:nixos/nixpkgs/7144088670febab7d2c07ca5c3521b51109d87a8#aws-workspaces
```

if I run e.g. `nix run --impure github:nixos/nixpkgs/7144088670febab7d2c07ca5c3521b51109d87a8#leafpad` within the container it works fine.

I get the same blank page on my NixOS 24.05 laptop.

Can anyone else confirm?
