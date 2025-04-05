From: "tanya1866" <tanya1866@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tailscale: fix masked systemd service
Date: Sat, 05 Apr 2025 12:04:50 +0000
Message-ID: <396307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396307
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `tailscaled.service` is masked due to the upstream systemd unit being installed as part of the NixOS module via `systemd.packages = [ cfg.package ], conflicting with the NixOS module’s service definition.

Fix: Added explicit `ExecStart` to the `systemd.services.tailscaled` definition, overriding the upstream unit’s settings.

Closes #396157
Maintainers: @martinbaillie @06kellyjac @mfrw @pyrox0

---
GitHub: https://github.com/NixOS/nixpkgs/pull/396307
base-commit: 6c601a5874dcb7d2654a935c447d11f9d8b28809
