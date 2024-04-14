From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_24.05_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Sun, 14 Apr 2024 10:09:16 +0000
Message-ID: <303286.c2053994262@nixpkgs.nixlore.dev>
In-Reply-To: <303286@nixpkgs.nixlore.dev>
References: <303286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303286#issuecomment-2053994262
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if this should be considered a blocker but without #299589 `composable_kernel` in the ROCm packages is not cached by hydra and since it takes multiple hours to build even on a 64 core machine it's essentially unusable without the cache.
> 
> Cc @mschwaig

Yes. Landing https://github.com/NixOS/nixpkgs/pull/299589 would be important, since I would consider ROCm 6.0 effectively broken without it. If we cannot backport this later I would consider it a blocker.

It would be nice it we could also get in get in https://github.com/NixOS/nixpkgs/pull/298388, to get ROCm working out of the box on more GPUs, since there are users on stable releases, who have opened issues related to that (https://github.com/NixOS/nixpkgs/issues/302412).
