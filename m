From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "Use mkImageMediaOverride for filesystem attributes of various images"
Date: Tue, 29 Apr 2025 03:13:03 +0000
Message-ID: <402716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402716
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#397330

Reverting immediately because of the severity. The intended change from the original PR can be reintroduced in a more carefully reviewed and tested PR.

The change as it is now will break existing nixos deployments on all of these platforms. Any additional mounts defined in modules that import these will get shadowed. See [this](https://github.com/NixOS/nixpkgs/pull/397330#issuecomment-2837315239) for an example.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/402716
base-commit: 81229d110895c60aa462aa63aee9e0ac651b6b82
