From: "John Hao" <johnhaoallwood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyfa: init at 2.57.3
Date: Wed, 17 Jan 2024 16:33:05 +0000
Message-ID: <281585.patch.981433528615@nixpkgs.nixlore.dev>
In-Reply-To: <281585@nixpkgs.nixlore.dev>
References: <281585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281585/commits/981433528615b8c0338d092d4be728961bb2fc3b
X-GitHub-Login: PacificViking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyfa/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/py/pyfa/package.nix

diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
new file mode 100644
index 000000000000..52555dd3a8e0
--- /dev/null
+++ b/pkgs/by-name/py/pyfa/package.nix
@@ -0,0 +1,25 @@
+{ lib
+, appimageTools
+, fetchurl
+}:
+
+appimageTools.wrapType2 rec {
+  name = "pyfa";
+  version = "2.57.3";
+  src = fetchurl {
+    url = "https://github.com/pyfa-org/Pyfa/releases/download/v${version}/pyfa-v${version}-linux.AppImage";
+    hash = "sha256-IS+yYYn+aRh8QxCMmlQjV1ysR1rSmPgRSa+2+gKtw5c=";
+  };
+  extraPkgs = pkgs: with pkgs; [
+    libnotify
+    pcre2
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/pyfa-org/Pyfa/releases/tag/${version}";
+    description = "Python Fitting Assistant";
+    homepage = "https://github.com/pyfa-org/Pyfa";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ pacificviking ];
+  };
+}
