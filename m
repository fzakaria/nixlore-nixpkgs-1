From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prometheus-rasdaemon-exporter: fix sqlite connection setup
Date: Tue, 31 Dec 2024 00:00:58 +0000
Message-ID: <369522.patch.5198009e5d05@nixpkgs.nixlore.dev>
In-Reply-To: <369522@nixpkgs.nixlore.dev>
References: <369522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369522/commits/5198009e5d055485312b6dc1c674e3ba6b01c41d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f7dea2cd214c33efbe052c3fa6ac567ac41b20a1)
---
 pkgs/by-name/pr/prometheus-rasdaemon-exporter/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pr/prometheus-rasdaemon-exporter/package.nix b/pkgs/by-name/pr/prometheus-rasdaemon-exporter/package.nix
index f4d00872c8fe..2eff4095d2a3 100644
--- a/pkgs/by-name/pr/prometheus-rasdaemon-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-rasdaemon-exporter/package.nix
@@ -28,6 +28,12 @@ python3Packages.buildPythonApplication {
       url = "https://github.com/sanecz/prometheus-rasdaemon-exporter/commit/c9ab08e8918497edb8f1ab0f933fa270cb7860a8.patch";
       hash = "sha256-QtjzXuxPG7e+cgUDVbAVNY4VyBp3W5+vQDAvFJ9t92I=";
     })
+    # Fix sqlite3.connect URI passing
+    # https://github.com/sanecz/prometheus-rasdaemon-exporter/pull/2
+    (fetchpatch2 {
+      url = "https://github.com/sanecz/prometheus-rasdaemon-exporter/commit/52f6c47b77f480cd7f83853a2baffffb45f77b37.patch";
+      hash = "sha256-XYeWMkAhWJIOUKLeTstIJr3P37Jwt8tzRURCvlrrxVs=";
+    })
   ];
 
   build-system = with python3Packages; [
