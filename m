From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Sun, 20 Apr 2025 11:54:59 +0000
Message-ID: <393359.c2817135139@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2817135139
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was working on dropping the outdated, unmaintained and partially vulnerable `libsoup_2_4`.
With that project, there are a couple sets of package drops still pending:
- https://github.com/NixOS/nixpkgs/pull/400308
- https://github.com/NixOS/nixpkgs/pull/400310

It is not possible to completely drop `libsoup_2_4`, but dropping it from current mass-rebuild status to about roughly 100 reverse dependencies is possible with the following PRs:
- https://github.com/NixOS/nixpkgs/pull/398783
    - https://github.com/NixOS/nixpkgs/pull/398999
    - https://github.com/NixOS/nixpkgs/pull/398018
- https://github.com/NixOS/nixpkgs/pull/400157

While this isn't directly release-critical, i believe we should attempt to not ship the outdated library in 25.05 where not explicitly necessary.

This should happen before block to breaking changes: While i did my best to assure all these things do not break anything, there is a symbol collision when both `libsoup_2_4` and `libsoup_3` shared objects are loaded in the same process, which is why i wouldn't feel confident backporting this later.
