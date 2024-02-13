From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rebuild policy for tiny packages is unclear
Date: Tue, 13 Feb 2024 11:35:41 +0000
Message-ID: <288515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288515
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We have at least two package sets that contain a bunch of tiny packages which usually take mere seconds to build each, even on a slow machine. The emacsPackages contain ~6000 packages and vimPlugins ~1500.

It has occurred multiple times that changes causing a rebuild of these were merged to master based on the assumption that the builds would progress very quickly despite the large absolute number because each build is *tiny*.  

Extrapolating from a few spot-checks tells me that my NAS CPU (Celeron J4105) would be able to build all of them in less than a day in a local build scenario. It would therefore stand to reason that hydra with all of its builders that are each many times faster than my NAS CPU should be able to build all of these in mere hours which to me sounds acceptable for a master merge.

That is a theory however and has not been validated in practice. The nature of remote builds which hydra employs has a significant overhead for each build, so it is possible that the mere seconds of local build time are not representative of the real build time that each build causes in a hydra setting.

Until it has been demonstrated how significant the impact of thousands of tiny packages on the throughput of the build farm is, we should lay out a clear policy regarding this issue.

Incidents I know of:

https://github.com/NixOS/nixpkgs/pull/270558  
https://github.com/NixOS/nixpkgs/pull/288314

@vcunat @mweinelt @jian-lin @Kranzes @samueldr

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288515
