From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: 5.7.1 -> 5.8.0
Date: Thu, 10 Apr 2025 17:44:39 +0000
Message-ID: <397667.c2794674082@nixpkgs.nixlore.dev>
In-Reply-To: <397667@nixpkgs.nixlore.dev>
References: <397667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397667#issuecomment-2794674082
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is failing in `fixupPhase` with:
```
Moving /nix/store/3zw12avd4c3h07a0rpl35jvqhv0gfx6l-xrootd-5.8.0-bin/bin/xrootd-config to /nix/store/6vnmipw8p1hc6cmkrsq9v1ay7j6iycq2-xrootd-5.8.0-dev/bin/xrootd-config
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
Moving /nix/store/jbh4667k5zm74h9wv8y1j11x89cv6pnd-xrootd-5.8.0/include to /nix/store/6vnmipw8p1hc6cmkrsq9v1ay7j6iycq2-xrootd-5.8.0-dev/include
mv: cannot overwrite '/nix/store/6vnmipw8p1hc6cmkrsq9v1ay7j6iycq2-xrootd-5.8.0-dev/include/xrootd': Directory not empty
```

I bisected it to https://github.com/xrootd/xrootd/commit/9387f645b8133f4a23d2460f5e84f4414d1cb147.
I suspect that it is related to https://github.com/xrootd/xrootd/commit/9387f645b8133f4a23d2460f5e84f4414d1cb147#diff-7b25d5f1cdc3ff8d39ffeb84e4285b93dcdce7bb4ed29217eed6d2702b26994dR107-R120
