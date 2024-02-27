From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad: 7.0.10 -> 8.0.1
Date: Tue, 27 Feb 2024 03:11:09 +0000
Message-ID: <291134.r1902436032@nixpkgs.nixlore.dev>
In-Reply-To: <291134@nixpkgs.nixlore.dev>
References: <291134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291134#pullrequestreview-1902436032
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @evils! For the record, kikit does not seem to be buildable on this branch. How I tested:
```
$ nix-build -E 'let pkgs = import (builtins.fetchTarball { url = "https://github.com/NixOS/nixpkgs/archive/e70e1370a88f86ea989902e140172e9cff0d379a.tar.gz"; }) {}; in pkgs.kicad.override {addons=[pkgs.kicadAddons.kikit pkgs.kicadAddons.kikit-library];}'
...
not ok 38 Dumping preset with plugin
# (in test file /build/source/test/system/panelize.bats, line 301)
#   `kikit panelize --dump preset-plugin.json \' failed
# 01:58:47: Error: Directory '/homeless-shelter' couldn't be created (error 13: Permission denied)
# 01:58:47: Error: Directory '/homeless-shelter/.config/kicad/8.0' couldn't be created (error 2: No such file or directory)
# An error occurred: module 'pcbnewTransition.pcbnew' has no attribute 'EDA_RECT'
# No output files produced
# Traceback (most recent call last):
#   File "/nix/store/79gz22x7k5q7755hzcnz501g0is7fsd3-kikit-1.4.0/lib/python3.11/site-packages/kikit/panelize_ui.py", line 217, in panelize
#     doPanelization(input, output, preset, plugin)
#   File "/nix/store/79gz22x7k5q7755hzcnz501g0is7fsd3-kikit-1.4.0/lib/python3.11/site-packages/kikit/panelize_ui.py", line 266, in doPanelization
#     ki.buildLayout(preset, panel, input, sourceArea)
#   File "/nix/store/79gz22x7k5q7755hzcnz501g0is7fsd3-kikit-1.4.0/lib/python3.11/site-packages/kikit/panelize_ui_impl.py", line 268, in buildLayout
#     substrates = lPlugin.buildLayout(panel, sourceBoard, sourceArea)
#                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
#   File "/build/source/test/resources/testplugin.py", line 33, in buildLayout
#     panel.appendBoard(inputFile, pcbnew.wxPointMM(0, 0), sourceArea)
#   File "/nix/store/79gz22x7k5q7755hzcnz501g0is7fsd3-kikit-1.4.0/lib/python3.11/site-packages/kikit/panelize.py", line 991, in appendBoard
#     drawings = collectItems(board.GetDrawings(), enlargedSourceArea)
#                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
#   File "/nix/store/79gz22x7k5q7755hzcnz501g0is7fsd3-kikit-1.4.0/lib/python3.11/site-packages/kikit/common.py", line 83, in collectItems
#     return list([x for x in boardCollection if fitsIn(x.GetBoundingBox(), sourceArea)])
#                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
#   File "/nix/store/79gz22x7k5q7755hzcnz501g0is7fsd3-kikit-1.4.0/lib/python3.11/site-packages/kikit/common.py", line 83, in <listcomp>
#     return list([x for x in boardCollection if fitsIn(x.GetBoundingBox(), sourceArea)])
#                                                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
#   File "/nix/store/79gz22x7k5q7755hzcnz501g0is7fsd3-kikit-1.4.0/lib/python3.11/site-packages/kikit/common.py", line 49, in fitsIn
#     assert isinstance(what, (BOX2I, VECTOR2I, pcbnew.wxPoint, pcbnew.EDA_RECT))
#                                                               ^^^^^^^^^^^^^^^
# AttributeError: module 'pcbnewTransition.pcbnew' has no attribute 'EDA_RECT'
ok 39 Present a single board # skip PcbDraw is not available, skipping
ok 40 Steel stencils
ok 41 Steel stencils with cutout
ok 42 Printed stencils
make: *** [Makefile:40: test-system] Error 1
```
I see this is fixed upstream in https://github.com/yaqwsx/KiKit/commit/c920ba3ca87d7878a330e34297ace922b26c0d84, which was released just 16 hours ago in kikit 1.5.0. Looking at the ryantm update logs, I think it just hasn't realized there's a new version of kikit yet: https://r.ryantm.com/log/kikit/ (the last run was 3 days ago on 2024-02-23). I did try upgrading locally, and I see a new test failure, though. If it's ok, I'd like to wait a day to see if the update bot sends in an update PR (I'm a quite new maintainer of nixpkgs and would like to learn how to fix a broken auto-update PR).
