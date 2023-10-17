From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.velbus-aio: skip bulk updates
Date: Tue, 17 Oct 2023 13:13:00 +0000
Message-ID: <261637.patch.bffc9a96e0c7@nixpkgs.nixlore.dev>
In-Reply-To: <261637@nixpkgs.nixlore.dev>
References: <261637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261637/commits/bffc9a96e0c7bd10ac2692976fe84e028959d553
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/velbus-aio/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/velbus-aio/default.nix b/pkgs/development/python-modules/velbus-aio/default.nix
index dda198ff95cc..d996d4d25014 100644
--- a/pkgs/development/python-modules/velbus-aio/default.nix
+++ b/pkgs/development/python-modules/velbus-aio/default.nix
@@ -37,6 +37,12 @@ buildPythonPackage rec {
     "velbusaio"
   ];
 
+  # Has a "20212.6.2" tag which is a typo — it should be "2022.6.2".
+  # This makes the automatic updater try to downgrade to this version,
+  # e.g. dabe0b38a4d391191e93efd70c6159ea034759eb
+  # Upstream issue: https://github.com/Cereal2nd/velbus-aio/issues/82
+  passthru.skipBulkUpdate = true;
+
   meta = with lib; {
     description = "Python library to support the Velbus home automation system";
     homepage = "https://github.com/Cereal2nd/velbus-aio";
