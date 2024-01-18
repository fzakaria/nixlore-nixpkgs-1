From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Thu, 18 Jan 2024 15:24:15 +0000
Message-ID: <281576.rc1457602266@nixpkgs.nixlore.dev>
In-Reply-To: <281576.patch.63746cac08fe@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev> <281576.patch.63746cac08fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#discussion_r1457602266
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh b/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh

This is all awesome, but let's keep in mind that this is introducing one more new concept in Nixpkgs, increasing the total complexity. Maybe we should consider masquerading as more familiar nixpkgs things, e.g. as hooks - not because they are a better alternative, but because they are already a thing...

For instance, instead of making this a function (which surely is more flexible and versatile) we could implement this as a `autoFixElfsPhase` (arbitrary name) which we'd add, guarded, to `postFixupHooks` upon sourcing. This `autoFixElfsPhase` would then scan an array of function names called e.g. `autoFixElfsHooks` and those would be simple functions, not HOFs.

This is more restrictive but hopefully also more familiar...
