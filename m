From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archiver: tag with knownVulnerabilities for CVE-2024-0406
Date: Tue, 14 Jan 2025 13:39:09 +0000
Message-ID: <373740.patch.2c17089904cd@nixpkgs.nixlore.dev>
In-Reply-To: <373740@nixpkgs.nixlore.dev>
References: <373740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373740/commits/2c17089904cd1c6b0b0a358507c27343b26dcdf4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/advisories/GHSA-rhh4-rh7c-7r5v

Package is also unmaintained so no fix will be issued in a released
version
https://github.com/mholt/archiver/commit/3ce15a5ce0779a7b2249679e8d2883906fa9117f

(cherry picked from commit ad0441c05289fd03752918ad7a1354655503946c)
---
 pkgs/by-name/ar/archiver/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ar/archiver/package.nix b/pkgs/by-name/ar/archiver/package.nix
index 13593168edd8..ed8f4c909ccf 100644
--- a/pkgs/by-name/ar/archiver/package.nix
+++ b/pkgs/by-name/ar/archiver/package.nix
@@ -33,5 +33,9 @@ buildGoModule rec {
     mainProgram = "arc";
     license = licenses.mit;
     maintainers = with maintainers; [ kalbasit ];
+    knownVulnerabilities = [
+      "CVE-2024-0406"
+      "Package is unmaintained upstream"
+    ];
   };
 }
