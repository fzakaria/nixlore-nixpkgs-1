From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.lexilang: init at 1.0.1, python311Packages.libretranslate: 1.5.2 -> 1.5.5
Date: Wed, 21 Feb 2024 09:51:49 +0000
Message-ID: <282824.c1956272211@nixpkgs.nixlore.dev>
In-Reply-To: <282824@nixpkgs.nixlore.dev>
References: <282824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282824#issuecomment-1956272211
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update lexilang:
```diff
diff --git a/pkgs/development/python-modules/lexilang/default.nix b/pkgs/development/python-modules/lexilang/default.nix
index 5bd64ae8b760..5e75dac8848d 100644
--- a/pkgs/development/python-modules/lexilang/default.nix
+++ b/pkgs/development/python-modules/lexilang/default.nix
@@ -24,6 +24,10 @@ buildPythonPackage rec {
     setuptools
   ];

+  postBuild = ''
+    ${python.interpreter} test.py
+  '';
+
   checkPhase = ''
     runHook preCheck
     ${python.interpreter} test.py
@@ -34,6 +38,12 @@ buildPythonPackage rec {
     "lexilang"
   ];

+  postInstall = ''
+    cp -r $src/dictionaries/ $out/lib/python3.11/site-packages/
+    mkdir $out/lib/python3.11/site-packages/lexilang/data
+    cp $TMP/source/lexilang/data/words.pickle $out/lib/python3.11/site-packages/lexilang/data/words.pickle
+  '';
+
```
