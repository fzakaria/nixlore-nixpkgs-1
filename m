From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tparse: add ldflags
Date: Fri, 06 Sep 2024 03:01:30 +0000
Message-ID: <339961.patch.cac4da7aecbc@nixpkgs.nixlore.dev>
In-Reply-To: <339961@nixpkgs.nixlore.dev>
References: <339961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339961/commits/cac4da7aecbc43df9ab34943792ccd7db03bb8fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tparse/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/tp/tparse/package.nix b/pkgs/by-name/tp/tparse/package.nix
index 36067cbe21d9..58e65af868d2 100644
--- a/pkgs/by-name/tp/tparse/package.nix
+++ b/pkgs/by-name/tp/tparse/package.nix
@@ -19,6 +19,12 @@ buildGoModule {
 
   vendorHash = "sha256-soIti6o8BUnarPf5/bcMJKdEG0oRpDLMkQM6RlbZQ5I=";
 
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
   meta = {
     description = "CLI tool for summarizing go test output. Pipe friendly. CI/CD friendly";
     mainProgram = "tparse";
