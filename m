From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] qdigidoc: fix TSL loading
Date: Wed, 20 Nov 2024 13:19:31 +0000
Message-ID: <357559.patch.670866ad2239@nixpkgs.nixlore.dev>
In-Reply-To: <357559@nixpkgs.nixlore.dev>
References: <357559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357559/commits/670866ad22399feb93845d9de29cc9431869f0dc
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are what's used to regularly push new certificate fingerprints to
clients, so we need to keep the original URL configured.

Use the same approach as fedora, ship an "initial" TSL as a patch, and
also patch out the downloading part during the build phase.

This seems to reliably get ID Card and SmartID signing to work again.

Fixes #334397.
Fixes #307927.

(cherry picked from commit 0e29f0060834cbeefce408bfcf9ca37eb33b99aa)
---
 pkgs/tools/security/qdigidoc/default.nix   |    16 +-
 pkgs/tools/security/qdigidoc/sandbox.patch | 11123 +++++++++++++++++++
 2 files changed, 11128 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/tools/security/qdigidoc/sandbox.patch

[nixlore: this patch is 1896888 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/security/qdigidoc/default.nix b/pkgs/tools/security/qdigidoc/default.nix
diff --git a/pkgs/tools/security/qdigidoc/sandbox.patch b/pkgs/tools/security/qdigidoc/sandbox.patch

The whole patch: https://github.com/NixOS/nixpkgs/commit/670866ad22399feb93845d9de29cc9431869f0dc.patch
