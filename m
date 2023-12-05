From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] input-remapper: Don't use hacky "we-have-finalattrs-at-home"
Date: Tue, 05 Dec 2023 02:21:22 +0000
Message-ID: <272179.patch.1be120ca1ae2@nixpkgs.nixlore.dev>
In-Reply-To: <272179@nixpkgs.nixlore.dev>
References: <272179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272179/commits/1be120ca1ae242267e15dabe7d35d6d1462e6bad
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/input-remapper/default.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/inputmethods/input-remapper/default.nix b/pkgs/tools/inputmethods/input-remapper/default.nix
index c90eb780e7d6..e1eb48503339 100644
--- a/pkgs/tools/inputmethods/input-remapper/default.nix
+++ b/pkgs/tools/inputmethods/input-remapper/default.nix
@@ -51,6 +51,9 @@ in
   '' + lib.optionalString withDebugLogLevel ''
     # if debugging
     substituteInPlace inputremapper/logger.py --replace "logger.setLevel(logging.INFO)"  "logger.setLevel(logging.DEBUG)"
+  '' + ''
+    # set revision for --version output
+    echo "COMMIT_HASH = '${src.rev}'" > inputremapper/commit_hash.py
   '';
 
   doCheck = withDoCheck;
@@ -144,14 +147,4 @@ in
     maintainers = with maintainers; [ LunNova ];
     mainProgram = "input-remapper-gtk";
   };
-}).overrideAttrs (final: prev: {
-  # Set in an override as buildPythonApplication doesn't yet support
-  # the `final:` arg yet from #119942 'overlay style overridable recursive attributes'
-  # this ensures the rev matches the input src's rev after overriding
-  # See https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293/7 for more
-  # discussion
-  postPatch = prev.postPatch or "" + ''
-    # set revision for --version output
-    echo "COMMIT_HASH = '${final.src.rev}'" > inputremapper/commit_hash.py
-  '';
 })
