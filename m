From: "Josh Hoffer" <jhoffer@sansorgan.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Document addition of `nixMeta` field
Date: Fri, 27 Jun 2025 16:33:12 +0000
Message-ID: <420575.patch.538a47adf03c@nixpkgs.nixlore.dev>
In-Reply-To: <420575@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575/commits/538a47adf03cd6254e8dc6aa8f7f53b07e441ad3
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 86a73b8f2d6e..7196c0895bdb 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -314,6 +314,9 @@
 
 - `meta.mainProgram`: Changing this `meta` entry can lead to a package rebuild due to being used to determine the `NIX_MAIN_PROGRAM` environment variable.
 
+-  mkDerivation populates a `nixMeta` field  on the derivation containing the following `meta` fields if present: `mainProgram`, `license`, `vendor`, `identifiers`.
+   `nixMeta` is an attribute set if `__structuredAttrs` is true otherwise it's a JSON string of the same.
+
 - `forgejo-runner`: The upgrade to version 11 brings a license change from MIT to GPLv3-or-later.
 
 - `waydroid-nftables`: New variant of `waydroid` that supports nftables instead of iptables.
