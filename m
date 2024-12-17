From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/release-notes: warn multi-user no longer wants network-online
Date: Tue, 17 Dec 2024 08:06:11 +0000
Message-ID: <365809.patch.104c5a6283c8@nixpkgs.nixlore.dev>
In-Reply-To: <365809@nixpkgs.nixlore.dev>
References: <365809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365809/commits/104c5a6283c8dd1f0e55c9568648139072b7c4f5
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2505.section.md | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index f3a58367e055..4a1436732971 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -85,6 +85,16 @@
 
 - `gkraken` software and `hardware.gkraken.enable` option have been removed, use `coolercontrol` via `programs.coolercontrol.enable` option instead.
 
+- To avoid delaying user logins unnecessarily the `multi-user.target` is no longer ordered after `network-online.target`.
+  System services requiring a connection to start correctly must explicitly state so, i.e.
+  ```nix
+  systemd.services.<name> = {
+    wants = [ "network-online.target" ];
+    after = [ "network-online.target" ];
+  };
+  ```
+  This changed follows a deprecation period of one year started in NixOS 24.05 (see [PR #283818](https://github.com/NixOS/nixpkgs/pull/283818)).
+
 - `nodePackages.ganache` has been removed, as the package has been deprecated by upstream.
 
 - `containerd` has been updated to v2, which contains breaking changes. See the [containerd
