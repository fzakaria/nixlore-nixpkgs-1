From: "ztmzzz" <ztmzzz@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trzsz-go: init at 1.1.7
Date: Mon, 04 Mar 2024 10:32:40 +0000
Message-ID: <293203.patch.79c8b8b82e7a@nixpkgs.nixlore.dev>
In-Reply-To: <293203@nixpkgs.nixlore.dev>
References: <293203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293203/commits/79c8b8b82e7a221aab91a6ff35edcd351f98eecb
X-GitHub-Login: ztmzzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      | 11 +++++++++++
 pkgs/by-name/tr/trzsz-go/package.nix | 26 ++++++++++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/tr/trzsz-go/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 35e7ff665bcf..dcb2e3cd2b2f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21646,6 +21646,17 @@
     githubId = 332534;
     name = "Zach Shipko";
   };
+  ztmzzz = {
+    email = "ztmzzz@163.com";
+    github = "ztmzzz";
+    githubId = 41851415;
+    name = "Tianming Zhang";
+    keys = [
+      {
+        fingerprint = "6050 2DA5 AB4A 21D0 16D6  2F9E 1767 7378 51AB 1893";
+      }
+    ];
+  };
   ztzg = {
     email = "dd@crosstwine.com";
     github = "ztzg";
diff --git a/pkgs/by-name/tr/trzsz-go/package.nix b/pkgs/by-name/tr/trzsz-go/package.nix
new file mode 100644
index 000000000000..ab5c5c7d408b
--- /dev/null
+++ b/pkgs/by-name/tr/trzsz-go/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "trzsz-go";
+  version = "1.1.7";
+
+  src = fetchFromGitHub {
+    owner = "trzsz";
+    repo = "trzsz-go";
+    rev = "v${version}";
+    hash = "sha256-E9mp41bhBoRZCXFkLNn/ZV1XZeDf0KzbXOhVxt0bFF4=";
+  };
+
+  vendorHash = "sha256-XSVN2Qv3DXiAVZGxyCJoQoFKAPQMHp6j8f+MYfbOw/w=";
+
+  meta = with lib; {
+    description = "Makes all terminals that support local shell to support trzsz";
+    homepage = "https://github.com/trzsz/trzsz-go";
+    license = licenses.mit;
+    maintainers = [maintainers.ztmzzz];
+    platforms = platforms.linux ++ platforms.darwin ++ platforms.windows;
+  };
+}
