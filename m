From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lomiri.morph-browser: init at 1.1.0
Date: Wed, 21 Feb 2024 18:26:36 +0000
Message-ID: <262433.c1957633733@nixpkgs.nixlore.dev>
In-Reply-To: <262433@nixpkgs.nixlore.dev>
References: <262433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262433#issuecomment-1957633733
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be an issue with the latest imagemagick bump (https://github.com/NixOS/nixpkgs/pull/288208), bisected within the `nixpkgs-review` shell.
```
git bisect start
# Status: warte auf guten und schlechten Commit
# bad: [6c8d5bb7169c8bad0a5c203279524df1e7c673e6] morph-browser
git bisect bad 6c8d5bb7169c8bad0a5c203279524df1e7c673e6
# Status: warte auf gute(n) Commit(s), schlechter Commit bekannt
# good: [fbe2d5c2852179db37f7a6af92052309fad7b5ea] Merge pull request #285120 from OPNA2608/fix/lomiri-ui-toolkit-versioned-QML_IMPORTS_PATH
git bisect good fbe2d5c2852179db37f7a6af92052309fad7b5ea
# good: [e9b728e4fdbd2efee1eebad2e6e591b253e7b2f8] Merge pull request #284580 from D3vil0p3r/patch-5
git bisect good e9b728e4fdbd2efee1eebad2e6e591b253e7b2f8
# bad: [60abd7c1f985d0679675ec860024e7fa16f229ee] Merge pull request #288138 from ambroisie/tandoor-recipes-manage-script
git bisect bad 60abd7c1f985d0679675ec860024e7fa16f229ee
# bad: [db19b2874696e9d0adbd0078735831eab7b51c01] Merge pull request #285249 from GaetanLepage/torch
git bisect bad db19b2874696e9d0adbd0078735831eab7b51c01
# good: [b8a84834b23cc1edd649e9921bf7d5f5d9b4118d] Merge pull request #287766 from bobby285271/upd/gnome
git bisect good b8a84834b23cc1edd649e9921bf7d5f5d9b4118d
# good: [f7152e2e18a80a61e507c4be485ca1289dc8cffd] Merge pull request #287924 from wegank/msolve-bump
git bisect good f7152e2e18a80a61e507c4be485ca1289dc8cffd
# good: [113bb026d5d3d873a2c52787e26af10ebb5f30b0] Merge pull request #286850 from khaneliman/sketchybar
git bisect good 113bb026d5d3d873a2c52787e26af10ebb5f30b0
# bad: [88e66deef19b2b920a4bae96a9a7cb5f4eafb9a9] Merge pull request #287572 from trofi/invoiceplane-fix-hash
git bisect bad 88e66deef19b2b920a4bae96a9a7cb5f4eafb9a9
# bad: [a9ec8d4aa34ad005597cf8e67018c1112c0926e7] Merge pull request #287862 from D3vil0p3r/patch-12
git bisect bad a9ec8d4aa34ad005597cf8e67018c1112c0926e7
# good: [b54cebbc14d59a8768a878ccd0e0f0deaff099da] Merge pull request #286580 from SuperSamus/wine-update
git bisect good b54cebbc14d59a8768a878ccd0e0f0deaff099da
# bad: [36ab9337c0f92b09ce06146b2fd4f3b061780b77] Merge pull request #288208 from r-ryantm/auto-update/imagemagick
git bisect bad 36ab9337c0f92b09ce06146b2fd4f3b061780b77
# good: [2e26817d1275a81fed48318e4b26eb0739f0340c] Merge pull request #284707 from ocfox/tide
git bisect good 2e26817d1275a81fed48318e4b26eb0739f0340c
# good: [e03ad4b2f916504bcedeff945486d119ff71c2ea] Merge pull request #288213 from dotlambda/stem-1.8.3
git bisect good e03ad4b2f916504bcedeff945486d119ff71c2ea
# bad: [6a79a442b49967fd8ccae8eeb9f03a066d74eac4] imagemagick: 7.1.1-27 -> 7.1.1-28
git bisect bad 6a79a442b49967fd8ccae8eeb9f03a066d74eac4
# first bad commit: [6a79a442b49967fd8ccae8eeb9f03a066d74eac4] imagemagick: 7.1.1-27 -> 7.1.1-28
```

I can confirm via reverting some commits that https://github.com/NixOS/nixpkgs/pull/289264 had to disable some of its OCR tests due to degraded text recognition with this new version, and that their old tests work fine on the previous version. I'll also adjust the OCR part of the tests here.

(Not sure if this is worth escalating to an issue, prolly just a part of dealing with the OCR's moodiness. Just wanted to mention the path I took for figuring this out.)
