From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_jellyfin{,-web}:_10.10.1_=E2=86=92_10.10.2_?= =?utf-8?q?=E2=86=92_10.10.3?=
Date: Mon, 18 Nov 2024 08:42:40 +0000
Message-ID: <356897.c2482290717@nixpkgs.nixlore.dev>
In-Reply-To: <356897@nixpkgs.nixlore.dev>
References: <356897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356897#issuecomment-2482290717
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test:
```sh
# Fetch dotnet updates
git fetch https://github.com/corngood/nixpkgs dotnet-next
git checkout FETCH_HEAD
# [OPTIONAL] Rebase on top of trunk
git fetch https://github.com/nixos/nixpkgs master
git rebase FETCH_HEAD

# (Optionally, instead you could do:)
# git checkout <whatever branch you want>
# git fetch https://github.com/corngood/nixpkgs dotnet-next
# git cherry-pick upstream/master..FETCH_HEAD

# Cherry-pick Jellyfin update commit
git fetch https://github.com/vikanezrimaya/nixpkgs jellyfin-10.10.2
git cherry-pick FETCH_HEAD
# Build
nix build .#jellyfin
```
