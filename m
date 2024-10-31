From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apptainer: 1.3.4 -> 1.3.5
Date: Thu, 31 Oct 2024 16:57:21 +0000
Message-ID: <352568.r2408557810@nixpkgs.nixlore.dev>
In-Reply-To: <352568@nixpkgs.nixlore.dev>
References: <352568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352568#pullrequestreview-2408557810
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
nixpkgs_factor-lang on  HEAD (8bd3374) [$] 
❯ nix run .#apptainer -- exec "$(nix build --print-out-paths .#apptainer.tests.image-hello-cowsay)" hello | LANG=C.UTF-8 nix run .#apptainer -- exec "$(nix build --print-out-paths .#apptainer.tests.image-hello-cowsay)" cowsay
INFO:    gocryptfs not found, will not be able to use gocryptfs
INFO:    gocryptfs not found, will not be able to use gocryptfs
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
 _______________
< Hello, world! >
 ---------------
        \   ^__^
         \  (oo)\_______
            (__)\       )\/\
                ||----w |
                ||     ||
```
```
nixpkgs_factor-lang on  HEAD (8bd3374) [$] 
❯ nix-prefetch-github apptainer apptainer --rev v1.3.5
{
    "owner": "apptainer",
    "repo": "apptainer",
    "rev": "4382a1b71c8e0a22360b8098060ac4699ecdd084",
    "hash": "sha256-yBUCUHc9vgyKFqAOHXQjAYQnmN0yXSIvkpR/s3LNAmk="
}
```
```
nixpkgs_factor-lang on  HEAD (8bd3374) [$] took 5s 
❯ nix-prefetch --expr "{ sha256 }: ((import ./. { }).apptainer.overrideAttrs { vendorHash = sha256; }).goModules"
The fetcher will be called as follows:
> <unnamed> {
>   sha256 = "sha256:0000000000000000000000000000000000000000000000000000";
> }

sha256-W853++SSvkAYYUczbl8vnoBQZnimUdsAEXp4MCkLPBU=
```

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
