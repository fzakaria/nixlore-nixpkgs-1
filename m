From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5: refactor to reduce downstream closure size
Date: Sun, 17 Mar 2024 15:26:02 +0000
Message-ID: <277224.c2002508655@nixpkgs.nixlore.dev>
In-Reply-To: <277224@nixpkgs.nixlore.dev>
References: <277224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277224#issuecomment-2002508655
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on staging-next, because of missing `h5watch-shared` path on all four supported platforms. #295458

https://hydra.nixos.org/build/253019375

```
hdf5-cpp-threadsafe> -- Installing: /nix/store/qdwr3nax8m1isv3x8xnv66hj78l2lrif-hdf5-cpp-threadsafe-1.14.3/share/RELEASE.txt
hdf5-cpp-threadsafe> Moving /nix/store/qdwr3nax8m1isv3x8xnv66hj78l2lrif-hdf5-cpp-threadsafe-1.14.3/bin/ to /nix/store/vq858v6m053gpxj1m1fnj32d5dn3i4iv-hdf5-cpp-threadsafe-1.14.3-bin/bin/
hdf5-cpp-threadsafe> Moving /nix/store/vq858v6m053gpxj1m1fnj32d5dn3i4iv-hdf5-cpp-threadsafe-1.14.3-bin/bin/h5cc to /nix/store/qpivmvk3gibdj746a715pf4s0bj1bhcw-hdf5-cpp-threadsafe-1.14.3-dev/bin/h5cc
hdf5-cpp-threadsafe> Moving /nix/store/vq858v6m053gpxj1m1fnj32d5dn3i4iv-hdf5-cpp-threadsafe-1.14.3-bin/bin/h5c++ to /nix/store/qpivmvk3gibdj746a715pf4s0bj1bhcw-hdf5-cpp-threadsafe-1.14.3-dev/bin/h5c++
hdf5-cpp-threadsafe> mv: cannot stat '/nix/store/vq858v6m053gpxj1m1fnj32d5dn3i4iv-hdf5-cpp-threadsafe-1.14.3-bin/bin/h5watch-shared': No such file or directory
````
