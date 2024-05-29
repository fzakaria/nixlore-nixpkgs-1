From: "dg-nvm" <dg-nvm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fd: error while loading shared libraries: /nix/store/8wmrcw0p70bv0ivi316bysjfan4caib9-jemalloc-5.3.0/lib/libjemalloc.so.2: cannot allocate memory in static TLS block
Date: Wed, 29 May 2024 13:26:34 +0000
Message-ID: <315628.c2137414178@nixpkgs.nixlore.dev>
In-Reply-To: <315628@nixpkgs.nixlore.dev>
References: <315628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315628#issuecomment-2137414178
X-GitHub-Login: dg-nvm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also happening when force-upgrading:

```
nix-env -iA nixpkgs.fd
installing 'fd-10.1.0'
these 2 paths will be fetched (1.37 MiB download, 4.96 MiB unpacked):
  /nix/store/5gd7h1ghka73702j1vj4anckhayhnm3r-fd-10.1.0
  /nix/store/kli3hg1rll86madzxlj9prfy3j3vgqim-jemalloc-5.3.0
copying path '/nix/store/kli3hg1rll86madzxlj9prfy3j3vgqim-jemalloc-5.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5gd7h1ghka73702j1vj4anckhayhnm3r-fd-10.1.0' from 'https://cache.nixos.org'...
building '/nix/store/fi4pwnrvrnvjhbifln5m0cinc937yxnw-user-environment.drv'...
```

```
# /nix/store/5gd7h1ghka73702j1vj4anckhayhnm3r-fd-10.1.0/bin/fd
/nix/store/5gd7h1ghka73702j1vj4anckhayhnm3r-fd-10.1.0/bin/fd: error while loading shared libraries: /nix/store/kli3hg1rll86madzxlj9prfy3j3vgqim-jemalloc-5.3.0/lib/libjemalloc.so.2: cannot allocate memory in static TLS block
```
