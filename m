From: "Mostafa Khaled" <mostafa.khaled.5422@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hunspellDicts.ar: init at 3.7
Date: Sun, 05 Jan 2025 07:27:43 +0000
Message-ID: <371073.patch.7423c1731ac4@nixpkgs.nixlore.dev>
In-Reply-To: <371073@nixpkgs.nixlore.dev>
References: <371073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371073/commits/7423c1731ac4b762b5d0f0ee8890baa88ca98ee7
X-GitHub-Login: m04f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/hunspell/dictionaries.nix       | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
index 617b8ed5f3e6..944c1e8e9954 100644
--- a/pkgs/development/libraries/hunspell/dictionaries.nix
+++ b/pkgs/development/libraries/hunspell/dictionaries.nix
@@ -1097,4 +1097,30 @@ rec {
       maintainers = with lib.maintainers; [ honnip ];
     };
   };
+
+  ar = mkDict {
+    pname = "hunspell-dict-ar";
+    version = "3.7";
+
+    src = fetchFromGitHub {
+      owner = "linuxscout";
+      repo = "ayaspell";
+      rev = "36a90abb22c5033be58e709c8980160e0ce6c88c";
+      sha256 = "sha256-J4da/Gz9S61z/Q7Vads+pss65O0EoJ/4CaCDs+23UyA=";
+    };
+
+    buildFlags = [ "TEMPLATE=. build" ];
+
+    dictFileName = "ar";
+
+    readmeFile = "README.md";
+
+    meta = {
+      homepage = "https://github.com/linuxscout/ayaspell";
+      description = " AyaSpell Arabic Dictionary for Hunspell Spellchecker";
+      license = with lib.licenses; [ gpl2 lgpl21 mpl11 ];
+      platforms = lib.platforms.all;
+      maintainers = [ lib.maintainers.MostafaKhaled ];
+    };
+  };
 }
