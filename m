From: "c3n21" <c3n21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Tue, 29 Apr 2025 17:04:26 +0000
Message-ID: <399404.c2839609913@nixpkgs.nixlore.dev>
In-Reply-To: <399404@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#issuecomment-2839609913
X-GitHub-Login: c3n21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this support `pnp`?

I am trying to package verdaccio 6.1.2 which uses yarn berry and pnp for node modules resolution but it seems to break.

You can reproduce it like this:

```sh
git apply verdaccio.PATCH
git add pkgs/by-name/ve/verdaccio/package.nix
nix build  .#legacyPackages.x86_64-linux.verdaccio
./result/bin/verdaccio
```

The last command will throw an error about requiring a non-existent dependency

[verdaccio.PATCH](https://github.com/user-attachments/files/19964622/verdaccio.PATCH)
