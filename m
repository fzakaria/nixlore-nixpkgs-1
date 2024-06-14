From: "tri-ler" <tylerh689@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] octoprint.python.pkgs.fullscreen: init at 0.0.6
Date: Fri, 14 Jun 2024 22:18:50 +0000
Message-ID: <319926.patch.d1fe0f8d3f3a@nixpkgs.nixlore.dev>
In-Reply-To: <319926@nixpkgs.nixlore.dev>
References: <319926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319926/commits/d1fe0f8d3f3a90e6829229bbec20d392c4bb71fb
X-GitHub-Login: tri-ler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/octoprint/plugins.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
index 6bfbe11728e6..96de58bb41ce 100644
--- a/pkgs/applications/misc/octoprint/plugins.nix
+++ b/pkgs/applications/misc/octoprint/plugins.nix
@@ -193,6 +193,25 @@ in
     };
   };
 
+  fullscreen = buildPlugin rec {
+    pname = "fullscreen";
+    version = "0.0.6";
+
+    src = fetchFromGitHub {
+      owner = "BillyBlaze";
+      repo = "OctoPrint-FullScreen";
+      rev = version;
+      sha256 = "sha256-Z8twpj+gqgbiWWxNd9I9qflEAln5Obpb3cn34KwSc5A=";
+    };
+
+    meta = with lib; {
+      description = "Open webcam in fullscreen mode";
+      homepage = "https://github.com/BillyBlaze/OctoPrint-FullScreen";
+      license = licenses.agpl3Only;
+      maintainers = with maintainers; [ tri-ler ];
+    };
+  };
+
   gcodeeditor = buildPlugin rec {
     pname = "gcodeeditor";
     version = "0.2.12";
