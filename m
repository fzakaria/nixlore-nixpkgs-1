From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apptainer: 1.2.4 -> 1.2.5
Date: Mon, 04 Dec 2023 22:15:01 +0000
Message-ID: <269324.c1839576243@nixpkgs.nixlore.dev>
In-Reply-To: <269324@nixpkgs.nixlore.dev>
References: <269324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269324#issuecomment-1839576243
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you test the backport PR I'll merge it :)

For both `apptainer` and `singularity`, `passthru.tests.image-hello-cowsay` is the test case which is itself an image package built with the package to test and `singularity-tools.buildImale`. This means
1. If the CI builds the `passthru.tests` successfully, we are sure that basic image building functionality of the binary works alright.
2. It can be used to test basic image running functionality

```bash
set -eu -o pipefail

FLAKE_URL=github:NixOS/nixpkgs/backport-269324-to-23.11
IMAGE="$(nix build -L "$FLAKE_URL"#singularity.passthru.tests.image-hello-cowsay --print-out-paths)"
nix run "$FLAKE_URL"#singularity exec "$IMAGE" hello \
  | nix run "$FLAKE_URL"#singularity exec "$IMAGE" cowsay
```

As for the Nvidia GPU, I don't have a way to actually test it, since I haven't found a way to get the Nvidia card work on my laptop.
