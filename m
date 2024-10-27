From: "Andreas Zweili" <andreas@zweili.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dmarc-report-converter: add checkFlags to run the unittests
Date: Sun, 27 Oct 2024 13:58:56 +0000
Message-ID: <351666.patch.eeed5c04c92b@nixpkgs.nixlore.dev>
In-Reply-To: <351666@nixpkgs.nixlore.dev>
References: <351666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351666/commits/eeed5c04c92b27d6b0ad547df7e420a2cee5fffe
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmarc-report-converter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dm/dmarc-report-converter/package.nix b/pkgs/by-name/dm/dmarc-report-converter/package.nix
index 8f5b3eb44270..507fbe4a4300 100644
--- a/pkgs/by-name/dm/dmarc-report-converter/package.nix
+++ b/pkgs/by-name/dm/dmarc-report-converter/package.nix
@@ -19,6 +19,8 @@ buildGoModule rec {
 
   vendorHash = null;
 
+  checkFlags = [ "-mod=vendor ./cmd/... ./pkg/..." ];
+
   ldflags = [
     "-s"
     "-w"
