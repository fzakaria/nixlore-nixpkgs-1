From: "jfraudeau" <jfraudeau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pnpm.fetchDeps: non-deterministic hash
Date: Sun, 06 Jul 2025 10:17:10 +0000
Message-ID: <422889.c3041288586@nixpkgs.nixlore.dev>
In-Reply-To: <422889@nixpkgs.nixlore.dev>
References: <422889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422889#issuecomment-3041288586
X-GitHub-Login: jfraudeau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce the following docker command:
```
docker run --volume $(pwd)/tmp:/tmp nixos/nix nix build github:jfraudeau/repro-pnpm-deps --extra-experimental-features nix-command --extra-experimental-features flakes
```

```
error: hash mismatch in fixed-output derivation '/nix/store/7rak92cxhwd294v644z4bf2w0cq5viha-repro-pnpm-deps-pnpm-deps.drv':
         specified: sha256-9V5OSyYjlg7pYBZFrzaIsQXWudtMoNstkK3zNZ5SwdA=
            got:    sha256-pujz8LubvkaLuRcJgCc/agDDiiJEqJ9JqPcC+nvs1kU=
```

One of the offending files will be : `/nix/store/c2v2mddy8hv4fi65xpvq8ykjc8zi22ly-repro-pnpm-deps-pnpm-deps/v10/files/08/8
57352b7958603e77f9b30b27a6ace21861cefd25969ce4c7b669e635cddd71a94dc0f1a072172fdab63f719004e0f4a8bcc291668174e79e92f2a6351a61b`

When manually inspecting the tarball from npm at https://registry.npmjs.org/napi-postinstall/-/napi-postinstall-0.3.0.tgz we can see that the executable bit is not set which is highly variable across the npm ecosystem
