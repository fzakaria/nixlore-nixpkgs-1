From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python313Packages.patator: mark as broken
Date: Fri, 20 Jun 2025 20:04:31 +0000
Message-ID: <418520.patch.ed6840a95c30@nixpkgs.nixlore.dev>
In-Reply-To: <418520@nixpkgs.nixlore.dev>
References: <418520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418520/commits/ed6840a95c30ff189b16fa336125604b4fa3dffd
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still uses cx-oracle which is broken and was replaced by oracledb
https://github.com/lanjelot/patator/issues/234
---
 pkgs/development/python-modules/patator/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/patator/default.nix b/pkgs/development/python-modules/patator/default.nix
index c4ce6f7afbb8..b944a61c3586 100644
--- a/pkgs/development/python-modules/patator/default.nix
+++ b/pkgs/development/python-modules/patator/default.nix
@@ -61,5 +61,8 @@ buildPythonPackage rec {
     homepage = "https://github.com/lanjelot/patator";
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ y0no ];
+    # Still uses cx-oracle which is broken and was replaced by oracledb
+    # https://github.com/lanjelot/patator/issues/234
+    broken = true;
   };
 }
