From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Wed, 29 Jan 2025 21:55:03 +0000
Message-ID: <370750.c2622944694@nixpkgs.nixlore.dev>
In-Reply-To: <370750@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2622944694
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bluez` broke differently: ([Hydra](https://hydra.nixos.org/build/287129727/log))

```
ERROR: noBrokenSymlinks: the symlink
/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/bin/bluez-test-thermometer
points to a missing target
/nix/store/7r2x6qdd6mkb55hka7dsqbc8ag12mygd-bluez-5.79-test/test/test-thermometer
ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
```
Proposed fix: #377833
