From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] rocmPackages_6: init at 6.0.2(?)
Date: Tue, 20 Feb 2024 13:07:23 +0000
Message-ID: <289187.c1954179664@nixpkgs.nixlore.dev>
In-Reply-To: <289187@nixpkgs.nixlore.dev>
References: <289187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289187#issuecomment-1954179664
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some testing now, but I did not get to what I actually wanted to do yet.

By running `nixpkgs-review` I found that the build for `libjpeg-turbo`, which is upstream from `mivisionx-hip` is still failing on your branch. I think it was failing on master a few days ago as well.

I have not gotten to testing `llama-cpp` or `ollama` yet.

The command I ran is
```
nix run github:mic92/nixpks-review -- pr --checkout commit --build-args="--max-jobs 4"  289187
```
The ` --checkout commit` flag is to make sure that the broken `libjpeg-turbo` is not just on the merge target and `--build-args="--max-jobs 4" ` is because I think I run out of RAM without that.

I would like to have one of our branches in a state where everything builds, but it's a pain to test this since I only have 64 GB of RAM on my primary machine right now.
I actually started a run of`nixpkgs-review` in the cloud with 256 GB, but I will abort this now due to the issue with `libjpeg-turbo`.

I think to address this on your branch it would make sense to rebase your work onto a some state of master where all the dependencies of ROCm properly build. Alternatively waiting for a version of master where that build failure is resolved and removing the `-checkout commit` flag would work as well, but that's bad to collaborate on because it's a moving target.

Maybe it makes sense to move this out of the draft stage or do whatever else is required so that hydra can try building it.
