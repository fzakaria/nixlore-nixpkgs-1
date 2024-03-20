From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: envsubst segfaults on startup
Date: Wed, 20 Mar 2024 07:56:16 +0000
Message-ID: <297339.c2008977577@nixpkgs.nixlore.dev>
In-Reply-To: <297339@nixpkgs.nixlore.dev>
References: <297339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297339#issuecomment-2008977577
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebuilt multiple times, always the same hash (that's also the hash when substituting):
```
sha256sum /nix/store/cr7yw91iin64frbwaa8mq9j97b5y84lx-envsubst-1.4.2/bin/envsubst
b5e4d1870207897392636bd5494550c0aa82f53efc687908d0909876f53bd1b1  /nix/store/cr7yw91iin64frbwaa8mq9j97b5y84lx-envsubst-1.4.2/bin/envsubst
```
Maybe try to remove the store path and rebuild again?
Assuming your only GC-root referencing the path is ./result:
```sh
rm result*
nix store delete /nix/store/cr7yw91iin64frbwaa8mq9j97b5y84lx-envsubst-1.4.2
nix build --rebuild .#envsubst
```
