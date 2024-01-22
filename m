From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Mon, 22 Jan 2024 23:02:46 +0000
Message-ID: <281576.rc1462526414@nixpkgs.nixlore.dev>
In-Reply-To: <281576.rc1457602266@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev> <281576.rc1457602266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#discussion_r1462526414
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh b/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh

Not really an expert with setup hooks, but I don't think the approach in this PR is problematic. Nixpkgs is full of various approaches, and this fits right in.

Very generally I think explicit approaches are better than implicit ones. By being explicit, it's more obvious what happens, and it also allows evolving the behavior more easily, since you can just introduce a new function and deprecate the old one.
