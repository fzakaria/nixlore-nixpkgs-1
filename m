From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] superlu: 5.2.1 -> 7.0.0; openmolcas: unpin Boost
Date: Wed, 27 Nov 2024 18:43:14 +0000
Message-ID: <359050.c2504573009@nixpkgs.nixlore.dev>
In-Reply-To: <359050@nixpkgs.nixlore.dev>
References: <359050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359050#issuecomment-2504573009
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s a build‐time dependency, so I had to fix `superlu` to check whether `openmolcas` could be unpinned:

```
yuyuko:~/Developer/nixpkgs  (empty) (no description set)
❭ nix why-depends --derivation .#legacyPackages.x86_64-linux.{openmolcas,superlu}
/nix/store/ljkz2ic7z8xca2db2380pb5q7vl558bm-openmolcas-24.10.drv
└───/nix/store/57ya1bmb77z5fmd9dd54p98llxman2yy-armadillo-14.0.3.drv
    └───/nix/store/q4vf39pii368h9cliylbslvsfxi2b048-superlu-7.0.0.drv
```

Whether that’s sensible or not, I don’t know – I confess that I’m doing a tree‐wide clean‐up and couldn’t accurately describe exactly what this software does :)
