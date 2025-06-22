From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mdbook-plantuml
Date: Sun, 22 Jun 2025 06:21:14 +0000
Message-ID: <418867.c2993966955@nixpkgs.nixlore.dev>
In-Reply-To: <418867@nixpkgs.nixlore.dev>
References: <418867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418867#issuecomment-2993966955
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slight progress on the bisection:
```
git bisect start 'good'
# Status: warte auf guten und schlechten Commit
# good: [dc791e3dbb81095e66e72a30a7f6a10d4d2b88f4] Merge branch 'staging' into staging-next
git bisect good dc791e3dbb81095e66e72a30a7f6a10d4d2b88f4
# Status: warte auf schlechten Commit, 1 guter Commit bekannt
# bad: [9dda4f29b44431c48608c378fcfc5aa303f5e53f] libplacebo: drop the revert needed for mvp (#414326)
git bisect bad 9dda4f29b44431c48608c378fcfc5aa303f5e53f
# good: [3fde79ab4224c0e59adf4dc68d3fbfa420dda637] quaternion-qt5: remove (#410503)
git bisect good 3fde79ab4224c0e59adf4dc68d3fbfa420dda637
# bad: [14604e00fdcb3d00c62560a73c3afa405cb86df6] llvm_{12,13,14,15}: fix build with Python 3.13 (#412548)
git bisect bad 14604e00fdcb3d00c62560a73c3afa405cb86df6
# good: [6b312e2cca63e8577795dacfb7d474dba8c4c70c] Add multiple GPIO related packages by joan2937 (#352308)
git bisect good 6b312e2cca63e8577795dacfb7d474dba8c4c70c
# good: [0d5892c2270c9d3f6053798df5c126101dd3bbcc] gencfsm: fix build error (#411789)
git bisect good 0d5892c2270c9d3f6053798df5c126101dd3bbcc
# bad: [546d1ef5b7cb074a4b013afc076e4c76a6594f32] Merge remote-tracking branch 'origin/staging-next' into staging
git bisect bad 546d1ef5b7cb074a4b013afc076e4c76a6594f32
# bad: [4e9991808f7261320feb43e2b00cedbed4dd4ba6] libjpeg: 3.0.4 -> 3.1.0 (#384224)
git bisect bad 4e9991808f7261320feb43e2b00cedbed4dd4ba6
# good: [375f063181840f22fe287f56bf18bc3683a0b814] Merge staging-next into staging
git bisect good 375f063181840f22fe287f56bf18bc3683a0b814
```
