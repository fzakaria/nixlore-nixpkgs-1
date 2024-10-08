From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/modules/profiles/macos-builder.nix: Restore as alias
Date: Tue, 08 Oct 2024 08:50:48 +0000
Message-ID: <347255.patch.00355648f01d@nixpkgs.nixlore.dev>
In-Reply-To: <347255@nixpkgs.nixlore.dev>
References: <347255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347255/commits/00355648f01d146250564d7756b06fd638bf9c30
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/macos-builder.nix | 5 +++++
 1 file changed, 5 insertions(+)
 create mode 100644 nixos/modules/profiles/macos-builder.nix

diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
new file mode 100644
index 000000000000..896bb6bc9fbd
--- /dev/null
+++ b/nixos/modules/profiles/macos-builder.nix
@@ -0,0 +1,5 @@
+let lib = import ../../../lib;
+in
+  lib.warnIf (lib.isInOldestRelease 2411)
+    "nixos/modules/profiles/macos-builder.nix has moved to nixos/modules/profiles/nix-builder-vm.nix; please update your NixOS imports."
+    ./nix-builder-vm.nix
