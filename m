From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maigret: mark as broken on darwin
Date: Tue, 20 May 2025 06:38:34 +0000
Message-ID: <408958.patch.4f4b9450c0f4@nixpkgs.nixlore.dev>
In-Reply-To: <408958@nixpkgs.nixlore.dev>
References: <408958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408958/commits/4f4b9450c0f45fc987913bff9d5fbb01ccd4fb80
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f218242aa97ec50563b6c8d39aba72edd5881032)
---
 pkgs/by-name/ma/maigret/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/maigret/package.nix b/pkgs/by-name/ma/maigret/package.nix
index 02783588293e..cdea13a209a5 100644
--- a/pkgs/by-name/ma/maigret/package.nix
+++ b/pkgs/by-name/ma/maigret/package.nix
@@ -108,5 +108,6 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://maigret.readthedocs.io";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
