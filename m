From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 4.0.1 -> 4.0.2
Date: Fri, 17 Nov 2023 22:52:41 +0000
Message-ID: <267971.r1738062145@nixpkgs.nixlore.dev>
In-Reply-To: <267971@nixpkgs.nixlore.dev>
References: <267971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267971#pullrequestreview-1738062145
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

Tested with
```bash
set -eu -o pipefail

FLAKE_URL=github:GaetanLepage/nixpkgs/singularity
IMAGE="$(nix build -L "$FLAKE_URL"#singularity.passthru.tests.image-hello-cowsay --print-out-paths)"
nix run "$FLAKE_URL"#singularity exec "$IMAGE" hello \
  | nix run "$FLAKE_URL"#singularity exec "$IMAGE" cowsay
```
Result:
```
 _______________
< Hello, world! >
 ---------------
        \   ^__^
         \  (oo)\_______
            (__)\       )\/\
                ||----w |
                ||     ||
```

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
