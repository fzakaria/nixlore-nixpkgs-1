From: "Person1873" <87143469+Person1873@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] Create default.nix
Date: Sat, 09 Nov 2024 07:44:06 +0000
Message-ID: <354700.patch.ac839047d981@nixpkgs.nixlore.dev>
In-Reply-To: <354700@nixpkgs.nixlore.dev>
References: <354700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354700/commits/ac839047d981ebf9237699fbe71b90f41a4d16ce
X-GitHub-Login: Person1873
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwlmsg/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 pkgs/by-name/dw/dwlmsg/default.nix

diff --git a/pkgs/by-name/dw/dwlmsg/default.nix b/pkgs/by-name/dw/dwlmsg/default.nix
new file mode 100644
index 000000000000..65f66d2a79a2
--- /dev/null
+++ b/pkgs/by-name/dw/dwlmsg/default.nix
@@ -0,0 +1,13 @@
+let
+
+  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-24.05";
+
+  pkgs = import nixpkgs { config = {}; overlays = []; };
+
+in
+
+{
+
+  dwlmsg = pkgs.callPackage ./package.nix { };
+
+}
