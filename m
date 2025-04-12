From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mumble: crash on launch (missing paths/libs?)
Date: Sat, 12 Apr 2025 11:58:05 +0000
Message-ID: <392992.c2798802750@nixpkgs.nixlore.dev>
In-Reply-To: <392992@nixpkgs.nixlore.dev>
References: <392992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392992#issuecomment-2798802750
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_UNVERIFIED_

Seems to be pipewire according to my bisect. I'll try to verify later. Just wanted to post, so if someone else wanted to look at it, they could.
```
57cc1b49faeb8d6e67b0e353847ccd70d790b31d is the first bad commit
commit 57cc1b49faeb8d6e67b0e353847ccd70d790b31d
Author: K900 <me@0upti.me>
Date:   Thu Mar 6 16:48:36 2025 +0300

    pipewire: 1.2.7 -> 1.4.0

 pkgs/development/libraries/pipewire/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)
bisect found first bad commit
```
`bisect.log`
```
git bisect start
# status: waiting for both good and bad commits
# bad: [1cb88030ddfc681133a1be009c95543a5869fa65] nixos/whoami: init module (#397396)
git bisect bad 1cb88030ddfc681133a1be009c95543a5869fa65
# good: [36fd87baa9083f34f7f5027900b62ee6d09b1f2f] dyff: 1.9.0 -> 1.10.0 (#387766)
git bisect good 36fd87baa9083f34f7f5027900b62ee6d09b1f2f
# bad: [c9217c0c9b774778ca839ef0e958b8c4e898e7f7] python313Packages.click-option-group: 0.5.6 -> 0.5.7 (#392911)
git bisect bad c9217c0c9b774778ca839ef0e958b8c4e898e7f7
# bad: [806709c29dcdd9a72d9537e831ff15d8226de02d] seamly2d: 2025.2.24.204 -> 2025.3.3.205 (#387799)
git bisect bad 806709c29dcdd9a72d9537e831ff15d8226de02d
# bad: [89b4aa836e8ccef4cbed8efbb225d716b825948c] qtscrcpy: 3.1.2 -> 3.1.3 (#388400)
git bisect bad 89b4aa836e8ccef4cbed8efbb225d716b825948c
# good: [9751513fa398b539167dd13985a2069377f2ad54] uv-sort: init at 0.5.0 (#388382)
git bisect good 9751513fa398b539167dd13985a2069377f2ad54
# good: [2a88bbf7e577885c29f4cb4ec2b0a85b92fed235] vscode-extensions.angular.ng-template: 15.2.0 -> 19.2.0 (#388808)
git bisect good 2a88bbf7e577885c29f4cb4ec2b0a85b92fed235
# bad: [f05a30ee49f56e14e9e55a86850b47c41090996e] python312Packages.pylast: 5.4.0 -> 5.5.0 (#388872)
git bisect bad f05a30ee49f56e14e9e55a86850b47c41090996e
# good: [bfd9c381d03e37319155237e2f24f40135e902ff] betterdisplay: 3.3.2 -> 3.4.1 (#386433)
git bisect good bfd9c381d03e37319155237e2f24f40135e902ff
# bad: [cdb3c2bceba1cf0ec2ee4141062992e11f9cdc6e] trdl-client: 0.8.4 -> 0.8.7 (#388964)
git bisect bad cdb3c2bceba1cf0ec2ee4141062992e11f9cdc6e
# good: [5188ac6f0de9654101769d7fbf6600ffdc5fc378] apple-sdk: add multiple URLs for fetching SDK (#385650)
git bisect good 5188ac6f0de9654101769d7fbf6600ffdc5fc378
# good: [5ab5ab8a5ed098222fa2d8284ad692bdc6617090] termusic: 0.9.1 -> 0.10.0 (#388541)
git bisect good 5ab5ab8a5ed098222fa2d8284ad692bdc6617090
# good: [5a59e705cc0f403253d2e663039e44a1512872b2] python313Packages.vallox-websocket-api: modernize (#389022)
git bisect good 5a59e705cc0f403253d2e663039e44a1512872b2
# bad: [e735fed7a74a9b7a3c23b4a372c8b8f41cd4817c] Merge: epson-escpr2: 1.2.26 -> 1.2.27  (#388506)
git bisect bad e735fed7a74a9b7a3c23b4a372c8b8f41cd4817c
# skip: [605603cbde688588326a06e07ed70da7570ab82a] Merge staging-next into staging
git bisect skip 605603cbde688588326a06e07ed70da7570ab82a
# skip: [63c564ec348b551f4d5032ee5b14a3292714b801] darwin.network_cmds: remove obsolete TARGET_OS_* workaround (#371312)
git bisect skip 63c564ec348b551f4d5032ee5b14a3292714b801
# bad: [aca1e446e2d348c7e88aaf0dcb750d0a0d45c286] treewide: apply hack to packages that fail after GCC symlink changes
git bisect bad aca1e446e2d348c7e88aaf0dcb750d0a0d45c286
# good: [2d0f3e7d6ae6abeea23847ac80412855cddb6095] meson: remove bitcode patch
git bisect good 2d0f3e7d6ae6abeea23847ac80412855cddb6095
# good: [68a5a25381e3764095b64c858dab0092e8f37746] firefox-unwrapped: 136.0 -> 136.0.1 (#388936)
git bisect good 68a5a25381e3764095b64c858dab0092e8f37746
# good: [e3bf86c7b25d3ddb68f464086a2951777e7202a3] yara: 4.5.0 -> 4.5.2 (#371068)
git bisect good e3bf86c7b25d3ddb68f464086a2951777e7202a3
# bad: [8a731da52d8421f2545008e507dc59bf1a0fc78e] libcdio: build with large file aware on 32-bit
git bisect bad 8a731da52d8421f2545008e507dc59bf1a0fc78e
# good: [85c888c6960a1720b23a3d002fffba5e713c4158] Merge master into staging-next
git bisect good 85c888c6960a1720b23a3d002fffba5e713c4158
# good: [b3d7c5b413a3dabe2e7edc6d6ffe773898a6adec] [staging-next] libgbm: 24.3.4 -> 25.0.1, add small patch for The Future (#387540)
git bisect good b3d7c5b413a3dabe2e7edc6d6ffe773898a6adec
# bad: [39279939adf98df0bb548ec23420e9bea650e5dc] Merge master into staging-next
git bisect bad 39279939adf98df0bb548ec23420e9bea650e5dc
# bad: [c63e1d1dafd34f47f93e15c52f83fbf1528b16ba] nixos/pipewire: remove client-rt.conf support
git bisect bad c63e1d1dafd34f47f93e15c52f83fbf1528b16ba
# bad: [57cc1b49faeb8d6e67b0e353847ccd70d790b31d] pipewire: 1.2.7 -> 1.4.0
git bisect bad 57cc1b49faeb8d6e67b0e353847ccd70d790b31d
# good: [cb39a49be245617ddcb7ade622836edeb7644a34] Merge master into staging-next
git bisect good cb39a49be245617ddcb7ade622836edeb7644a34
# first bad commit: [57cc1b49faeb8d6e67b0e353847ccd70d790b31d] pipewire: 1.2.7 -> 1.4.0
```
EDIT: If I disable pipewire support, then it doesn't instantly crash. Will try to look further after dinner :)

EDIT2: I've bisected it on PipeWire, and found the commit. I'm going to open a issue on Mumble issue tracker.
```
git bisect start
# status: waiting for both good and bad commits
# good: [cc7439187f61dd73b81ca69f5dbccbb52ce970b2] 1.2.7
git bisect good cc7439187f61dd73b81ca69f5dbccbb52ce970b2
# status: waiting for bad commit, 1 good commit known
# bad: [df1c36aec2aaf9e2eb1596b6b55e72c15fb2088a] 1.4.0
git bisect bad df1c36aec2aaf9e2eb1596b6b55e72c15fb2088a
# good: [7b4c0dd5ecb40e4d2c153699a85c51e1460361e1] 1.2
git bisect good 7b4c0dd5ecb40e4d2c153699a85c51e1460361e1
# good: [9c19284f7f062a50e059b0593068429b345acf34] support: make the loop queue handling lockfree
git bisect good 9c19284f7f062a50e059b0593068429b345acf34
# good: [509e769aa5d04a025393f287dfc912a0e9f72978] core: inherit the default.clock.quantum-limit from the server
git bisect good 509e769aa5d04a025393f287dfc912a0e9f72978
# skip: [f60fe6d6e48e0e86e0e0c98bee8b68ad2dc662fc] docs: add more docs for the SPA modules
git bisect skip f60fe6d6e48e0e86e0e0c98bee8b68ad2dc662fc
# skip: [8b761ccb78a760027e9ace23a77a0edc820e1cf6] doc: try to add SPA modules
git bisect skip 8b761ccb78a760027e9ace23a77a0edc820e1cf6
# bad: [ffb19547b07ae960d20172de3ef0cfff3c98779d] bluez5: backend-native: Fix supported HF features
git bisect bad ffb19547b07ae960d20172de3ef0cfff3c98779d
# bad: [800cd53c5676730a950a696bccf09e67864d9a21] gst: sink: Whitespace fixups
git bisect bad 800cd53c5676730a950a696bccf09e67864d9a21
# bad: [86e74290397a45b3a8b706aef68647f92a63daee] gst: pipewiresink: don't flush bufferpool in PLAYING_TO_PAUSED
git bisect bad 86e74290397a45b3a8b706aef68647f92a63daee
# good: [b57b5703d6598e8b1c6853176de34834f9840407] gst: core: Properly report connection errors
git bisect good b57b5703d6598e8b1c6853176de34834f9840407
# good: [b952cfbe387788f469c9ad9af1619d50cccb0ea9] bluez5: remove resampler delay fudge factor
git bisect good b952cfbe387788f469c9ad9af1619d50cccb0ea9
# bad: [b70e99c41a399d4de933b10c775464e589ed81a2] stream: new api to return unused buffer
git bisect bad b70e99c41a399d4de933b10c775464e589ed81a2
# bad: [0913b3ef7b04993fb6bbe77c1843e4c741d96d9c] audioconvert: report delay in input rate
git bisect bad 0913b3ef7b04993fb6bbe77c1843e4c741d96d9c
# bad: [24bcacc6195ffbf8e40c9ea1374eb6666252eadc] conf: remove client-rt.conf
git bisect bad 24bcacc6195ffbf8e40c9ea1374eb6666252eadc
# first bad commit: [24bcacc6195ffbf8e40c9ea1374eb6666252eadc] conf: remove client-rt.conf
```
