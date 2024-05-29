From: "johnbchron" <johnbchron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `include_bytes` does not work as expected with`buildRustPackage` for git dependencies
Date: Wed, 29 May 2024 10:22:17 +0000
Message-ID: <312122.c2137070270@nixpkgs.nixlore.dev>
In-Reply-To: <312122@nixpkgs.nixlore.dev>
References: <312122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312122#issuecomment-2137070270
X-GitHub-Login: johnbchron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a FOD hash mismatch error. Are you sure things are up to date? Maybe the `Cargo.lock` is out of date?

```
error: hash mismatch in fixed-output derivation '/nix/store/a76g3p1ph5aljw2v8qkyiz28b5qm3xm7-aptos-core-e9b4212.drv':
         specified: sha256-53ObE7yoEMuZWjIAXXAm4hDBBKU1VhgEj/Zc9EQ4MBA=
            got:    sha256-uT/HGPsUhYDrOp4/fhRiRh5Jmi48zHLw7n9tR6Iupdo=
```

EDIT: I ran this without cloning using the following, so let me know if I should clone it instead (though it shouldn't matter)
```bash
nix build 'github:movementlabsxyz/movement?branch=nix-issue/rustBuildPackage#m1-da-light-node' -L
```
