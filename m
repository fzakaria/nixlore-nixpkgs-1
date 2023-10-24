From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.torchmetrics: tests.check fails due to duplicate packages
Date: Tue, 24 Oct 2023 13:51:31 +0000
Message-ID: <263144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263144
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`passthru.tests` is broken due to duplicate packages in the closure: I suspect this is because `pytorch-lightning` depends on `torchmetrics` and is provided the exposed copy of `torchmetrics`, not the one from `passthru.tests` with `doCheck = true`. I think that's what results in there being two copies of `torchmetrics` in the closure when try to test. I believe that should be handled in a followup PR.

_Originally posted by @ConnorBaker in https://github.com/NixOS/nixpkgs/issues/262759#issuecomment-1777247798_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263144
