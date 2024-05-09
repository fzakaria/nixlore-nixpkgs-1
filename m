From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 4.1.2 -> 4.1.3
Date: Thu, 09 May 2024 01:47:46 +0000
Message-ID: <310186.c2101782300@nixpkgs.nixlore.dev>
In-Reply-To: <310186@nixpkgs.nixlore.dev>
References: <310186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310186#issuecomment-2101782300
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source hash matches the one fetched using `nix-prefetch-github`. (This manual check is necessary against possible Hydra poisoning via PR, see https://github.com/NixOS/nix/issues/969#issuecomment-2096302974)

```console
$ nix-prefetch-github sylabs singularity --rev v4.1.3
{
    "owner": "sylabs",
    "repo": "singularity",
    "rev": "53e19ae1f4dce4777de981defa334ed6419cb334",
    "hash": "sha256-pR8zyMr23wcbDCXAysVEgGUDHkrfhLoVF3fjMLgZFYs="
}
```

The name of the `goModules` FOD contains the version of the main package, and should be automatically re-fetched upon version changes. This guarantees that the relevance of `vendorHash` as long as the packages build successfully and the source hash is relevant.

Both `singularity` and `singularity.tests.image-hello-cowsay` builds on x86_64-linux NixOS, showing that the updated SingularityCE builds images alright.

The image running functionality would still be affected by #295809, so I didn't test it.

~@GaetanLepage Could you help run `nixpkgs-review` for this PR? My current NixOS laptop doesn't have enough RAM to run it, and it would take a lot of time on my phone (NixOnDroid).~
