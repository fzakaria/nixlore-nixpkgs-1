From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextpnr: 0.7.0 -> 0.8.0
Date: Fri, 18 Apr 2025 20:37:33 +0000
Message-ID: <399630.c2816158083@nixpkgs.nixlore.dev>
In-Reply-To: <399630@nixpkgs.nixlore.dev>
References: <399630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399630#issuecomment-2816158083
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `glasgow` failure is because `sdcc` which is its dependency is broken for Darwin since the bump to 4.5.0. (Apparently it doesn't install man pages, which breaks the `man` output for the derivation.) So not related.

```
hydra-check sdcc --arch aarch64-darwin
Build Status for sdcc.aarch64-darwin on jobset nixpkgs/trunk
https://hydra.nixos.org/job/nixpkgs/trunk/sdcc.aarch64-darwin
✖ (Failed)  sdcc-4.5.0  2025-04-18  https://hydra.nixos.org/build/294924414
✖ (Failed)  sdcc-4.5.0  2025-04-11  https://hydra.nixos.org/build/294660615
✖ (Failed)  sdcc-4.5.0  2025-04-03  https://hydra.nixos.org/build/293335728
✖ (Failed)  sdcc-4.5.0  2025-03-13  https://hydra.nixos.org/build/292248825
✖ (Failed)  sdcc-4.5.0  2025-02-23  https://hydra.nixos.org/build/290550904
✖ (Failed)  sdcc-4.5.0  2025-02-07  https://hydra.nixos.org/build/288039863
✖ (Failed)  sdcc-4.5.0  2025-01-29  https://hydra.nixos.org/build/287247776
✔           sdcc-4.4.0  2025-01-20  https://hydra.nixos.org/build/285825661
✔           sdcc-4.4.0  2024-12-23  https://hydra.nixos.org/build/282807142
✔           sdcc-4.4.0  2024-12-03  https://hydra.nixos.org/build/280936895
```

I will hold this PR as draft until I run nixpkgs-review for linux.
