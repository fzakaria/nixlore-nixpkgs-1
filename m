From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add CUDA contributing section
Date: Mon, 09 Jun 2025 15:51:29 +0000
Message-ID: <414612.c2956198385@nixpkgs.nixlore.dev>
In-Reply-To: <414612@nixpkgs.nixlore.dev>
References: <414612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414612#issuecomment-2956198385
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a NixOS system with `~/.config/nixpkgs/config.nix`

```nix
{
  allowAliases = false;
  allowBroken = false;
  allowUnfree = true;
  checkMeta = true;
  contentAddressedByDefault = false;
  cudaCapabilities = [ "8.9" ];
  cudaSupport = true;
}
```

I was able to run 

```console
nix build --impure -L .#magma-cuda-static.passthru.tests.all
```

successfully.

On a non-NixOS system with the same `~/.config/nixpkgs/config.nix`, I was able to run

```console
nixglhost -- nix run --impure -L .#magma-cuda-static.passthru.testers.all
```

successfully.
