From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glasgow: 0-unstable-2025-01-26 -> 0-unstable-2025-07-28
Date: Sat, 26 Jul 2025 12:29:12 +0000
Message-ID: <382355.c3121743422@nixpkgs.nixlore.dev>
In-Reply-To: <382355@nixpkgs.nixlore.dev>
References: <382355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382355#issuecomment-3121743422
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, the Nix derivation should be using the vendored `glasgow.ihex` instead of rebuilding it. We have a [fully reproducible](https://glasgow-embedded.org/latest/develop/firmware.html#deploying-firmware) firmware build and deploy process which is more rigorous than what the derivation does. I have no intention of supporting arbitrary sdcc versions for building the firmware (we have enough variables as it is) and I would like to know exactly which binary code the device is running at any time.
> 
> If you want to rebuild the blob to verify its provenance you could reproduce the contents of the `deploy-firmware.sh` script to build it and then bytewise compare it with the checked-in version, which should be identical to the freshly built artifact.


Normally we try to use source builds instead of blobs wherever possible, so ideally we can build the firmware with Nix, and ensure it matches the one checked in the repository as part of the build. I think this can be left for a followup PR though, we aren't using the bundled ihex before this PR either.
