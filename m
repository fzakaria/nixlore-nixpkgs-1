From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] splice.nix: make `pkgs` `splicedPackages`
Date: Fri, 01 Nov 2024 18:22:13 +0000
Message-ID: <349316.rc1826155762@nixpkgs.nixlore.dev>
In-Reply-To: <349316.rc1826064971@nixpkgs.nixlore.dev>
References: <349316@nixpkgs.nixlore.dev> <349316.rc1826064971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349316#discussion_r1826155762
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

I've posted this patch a few times before, but it does still seem (when updated slightly (`gccCrossStageStatic` has a new attr name `gccWithoutTargetLibc` since that patch was written) and applied on top of this PR) to fix the infrec from inheriting from __splicedPackages: <https://github.com/lilyinstarlight/nixpkgs/commit/9639e73cc98cfc29174bec56c79e001d5ea9ea30>

I didn't do rigorous testing, but it does result in the same .drvs for already-cross-safe attrs I tested
