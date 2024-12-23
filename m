From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using `finalAttrs.src.tag` breaks if `src` is overriden to use `rev`
Date: Mon, 23 Dec 2024 21:04:45 +0000
Message-ID: <367739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367739
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`error: cannot coerce null to a string: null`

Happens in dunst as it now does `changelog = "https://github.com/dunst-project/dunst/blob/${finalAttrs.src.tag}/CHANGELOG.md";`

The fix is to not use finalAttrs in meta.

https://github.com/nix-community/nixpkgs-wayland/actions/runs/12472468718/job/34811407386#step:5:3478

https://github.com/NixOS/nixpkgs/pull/366584/files#r1896119706

https://github.com/NixOS/nixpkgs/pull/355973

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367739
