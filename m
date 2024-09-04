From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python311Packages.{torch,torch-bin}: 2.4.0 -> 2.4.1
Date: Wed, 04 Sep 2024 22:33:35 +0000
Message-ID: <339642.c2330266596@nixpkgs.nixlore.dev>
In-Reply-To: <339642@nixpkgs.nixlore.dev>
References: <339642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339642#issuecomment-2330266596
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like upstream correctly versioned `torchaudio`, so `fairseq` should build correctly now instead of throwing a fit because they left an `a` on the version for 2.4.0.

```console
error: build of '/nix/store/jnmzcay6slwj2smxjd28b0h2kbdhva9g-python3.11-fairseq-0.12.3.drv' on 'ssh-ng://nixos-build01' failed: builder for '/nix/store/jnmzcay6slwj2smxjd28b0h2kbdhva9g-python3.11-fairseq-0.12.3.drv' failed with exit code 1;
       last 25 log lines:
       > adding 'fairseq_cli/hydra_train.py'
       > adding 'fairseq_cli/interactive.py'
       > adding 'fairseq_cli/preprocess.py'
       > adding 'fairseq_cli/score.py'
       > adding 'fairseq_cli/train.py'
       > adding 'fairseq_cli/validate.py'
       > adding 'fairseq-0.12.3.dist-info/LICENSE'
       > adding 'fairseq-0.12.3.dist-info/METADATA'
       > adding 'fairseq-0.12.3.dist-info/WHEEL'
       > adding 'fairseq-0.12.3.dist-info/entry_points.txt'
       > adding 'fairseq-0.12.3.dist-info/top_level.txt'
       > adding 'fairseq-0.12.3.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built fairseq-0.12.3-cp311-cp311-linux_x86_64.whl
       > Finished creating a wheel...
       > /build/source/dist /build/source
       > Unpacking to: unpacked/fairseq-0.12.3...OK
       > Repacking wheel as ./fairseq-0.12.3-cp311-cp311-linux_x86_64.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > buildPhase completed in 58 seconds
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for fairseq-0.12.3-cp311-cp311-linux_x86_64.whl
       >   - torchaudio>=0.8.0 not satisfied by version 2.4.0a0
       For full logs, run 'nix log /nix/store/jnmzcay6slwj2smxjd28b0h2kbdhva9g-python3.11-fairseq-0.12.3.drv'.
```
