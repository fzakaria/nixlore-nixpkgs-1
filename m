From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: v0.14.4 -> v0.14.5
Date: Thu, 02 Jan 2025 19:09:40 +0000
Message-ID: <370326.c2568244543@nixpkgs.nixlore.dev>
In-Reply-To: <370326@nixpkgs.nixlore.dev>
References: <370326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370326#issuecomment-2568244543
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a build error because the hash of the deps has changed:

```
$ nix-build -A livebook
...
error: build of '/nix/store/5l3mwy2j3nb2g7zvdfcql0dkjdq9mar8-mix-deps-livebook-0.14.5.drv' on 'ssh-ng://nixdist@cibo.lan' failed: hash mismatch in fixed-output derivation '/nix/store/5l3mwy2j3nb2g7zvdfcql0dkjdq9mar8-mix-deps-livebook-0.14.5.drv':
         specified: sha256-jB6IOBX3LwdrEtaWY3gglo1HO2OhdiK8j3BgzfZ1nAU=
            got:    sha256-FrkM82LO7GIFpKQfhlEUrAuKu33BzPBs6OrWW4C6pI0=
error: builder for '/nix/store/5l3mwy2j3nb2g7zvdfcql0dkjdq9mar8-mix-deps-livebook-0.14.5.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/qgi9xglidgymx7lgmmg3hl9i54pf5qbn-livebook-0.14.5.drv' failed to build
```

I think the `mixFodDeps` hash needs to be updated as well.
