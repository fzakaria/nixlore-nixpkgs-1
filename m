From: "Emre Cebi" <emre@cebi.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] hunspellDict.tr_TR: init at v1.1.1
Date: Mon, 13 May 2024 17:05:22 +0000
Message-ID: <311416.patch.f18b72009368@nixpkgs.nixlore.dev>
In-Reply-To: <311416@nixpkgs.nixlore.dev>
References: <311416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311416/commits/f18b72009368a15ba8c8805be1d61ce04d2f3002
X-GitHub-Login: samemrecebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/hunspell/dictionaries.nix       | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
index 78c9ad7fe7b5..3608f805e942 100644
--- a/pkgs/development/libraries/hunspell/dictionaries.nix
+++ b/pkgs/development/libraries/hunspell/dictionaries.nix
@@ -967,4 +967,30 @@ rec {
       platforms = platforms.all;
     };
   };
+
+    /*
+  Turkish
+  */
+  tr_TR = tr_tr;
+  tr_tr = mkDict rec {
+    pname = "hunspell-dict-tr-tr";
+    version = "1.1.1";
+
+    src = fetchFromGitHub {
+      owner = "tdd-ai";
+      repo = "hunspell-tr";
+      rev = "7302eca5f3652fe7ae3d3ec06c44697c97342b4e";
+      hash = "sha256-r/I5T/1e7gcp2XZ4UvnpFmWMTsNqLZSCbkqPcgC13PE=";
+    };
+
+    dictFileName = "tr_TR";
+    readmeFile = "README.md";
+
+    meta = with lib; {
+      description = "Hunspell dictionary for Turkish (Turkey) from tdd-ai";
+      homepage = "https://github.com/tdd-ai/hunspell-tr/";
+      license = with licenses; [mpl20];
+      platforms = platforms.all;
+    };
+  };
 }
