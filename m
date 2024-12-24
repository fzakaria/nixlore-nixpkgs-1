From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plow: fix plow.passthru.tests
Date: Tue, 24 Dec 2024 04:46:02 +0000
Message-ID: <367800.patch.b9ce1f483ffd@nixpkgs.nixlore.dev>
In-Reply-To: <367800@nixpkgs.nixlore.dev>
References: <367800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367800/commits/b9ce1f483ffdc0402c54da2ad7ebc080d0bbd1e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plow/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pl/plow/package.nix b/pkgs/by-name/pl/plow/package.nix
index 82eca42c3821..c3620102724a 100644
--- a/pkgs/by-name/pl/plow/package.nix
+++ b/pkgs/by-name/pl/plow/package.nix
@@ -22,6 +22,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
+    "-X main.version=${version}"
   ];
 
   passthru.tests.version = testers.testVersion {
