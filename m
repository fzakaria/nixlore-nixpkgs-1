From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: john-rolling-2404 in nixos bulding doesn't compile
Date: Sat, 22 Feb 2025 17:15:51 +0000
Message-ID: <384257.c2676313272@nixpkgs.nixlore.dev>
In-Reply-To: <384257@nixpkgs.nixlore.dev>
References: <384257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384257#issuecomment-2676313272
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're welcome! Just FYI, I've found the hydra-check command to be helpful to find the build current status of packages.

```
$ hydra-check --channel master john
Build Status for john.x86_64-linux on jobset nixpkgs/trunk
https://hydra.nixos.org/job/nixpkgs/trunk/john.x86_64-linux
✔           john-rolling-2404  2025-02-20  https://hydra.nixos.org/build/290408001
✔           john-rolling-2404  2025-02-19  https://hydra.nixos.org/build/290189616
✖ (Failed)  john-rolling-2404  2025-02-07  https://hydra.nixos.org/build/287919508
✔           john-rolling-2404  2025-01-31  https://hydra.nixos.org/build/287390180
✔           john-rolling-2404  2025-01-20  https://hydra.nixos.org/build/285684725
✔           john-rolling-2404  2024-12-23  https://hydra.nixos.org/build/282784391
✔           john-rolling-2404  2024-12-03  https://hydra.nixos.org/build/280959241
✔           john-rolling-2404  2024-11-15  https://hydra.nixos.org/build/278507791
✔           john-rolling-2404  2024-10-31  https://hydra.nixos.org/build/276934657
✔           john-rolling-2404  2024-10-14  https://hydra.nixos.org/build/274986726

$ hydra-check --channel nixos-unstable john
Build Status for nixpkgs.john.x86_64-linux on jobset nixos/trunk-combined
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.john.x86_64-linux
✖ (Failed)  john-rolling-2404  2025-02-07  https://hydra.nixos.org/build/287828524
✔           john-rolling-2404  2025-01-31  https://hydra.nixos.org/build/287396992
✔           john-rolling-2404  2025-01-20  https://hydra.nixos.org/build/285953688
✔           john-rolling-2404  2024-12-25  https://hydra.nixos.org/build/282543504
✔           john-rolling-2404  2024-12-03  https://hydra.nixos.org/build/280704092
✔           john-rolling-2404  2024-11-16  https://hydra.nixos.org/build/278275473
✔           john-rolling-2404  2024-10-31  https://hydra.nixos.org/build/276620467
✔           john-rolling-2404  2024-10-14  https://hydra.nixos.org/build/274844095
✔           john-rolling-2404  2024-09-10  https://hydra.nixos.org/build/272117435
✔           john-rolling-2404  2024-09-01  https://hydra.nixos.org/build/271115491

$ hydra-check --channel 24.11 john
Build Status for nixpkgs.john.x86_64-linux on jobset nixos/release-24.11
https://hydra.nixos.org/job/nixos/release-24.11/nixpkgs.john.x86_64-linux
✔  john-rolling-2404  2025-01-26  https://hydra.nixos.org/build/286542806
✔  john-rolling-2404  2025-01-11  https://hydra.nixos.org/build/284884032
✔  john-rolling-2404  2024-12-18  https://hydra.nixos.org/build/282314781
✔  john-rolling-2404  2024-11-30  https://hydra.nixos.org/build/280133137
✔  john-rolling-2404  2024-11-16  https://hydra.nixos.org/build/278841240
```
