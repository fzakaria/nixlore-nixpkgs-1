From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.Perennial: init at unstable-2024-12-16
Date: Thu, 17 Oct 2024 17:10:00 +0000
Message-ID: <349328.patch.479b4fe389e5@nixpkgs.nixlore.dev>
In-Reply-To: <349328@nixpkgs.nixlore.dev>
References: <349328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349328/commits/479b4fe389e5bf70f7c207a32b9c48e0aea4e901
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/Perennial/default.nix         | 75 +++++++++++++++++++
 pkgs/top-level/coq-packages.nix               |  1 +
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/development/coq-modules/Perennial/default.nix

diff --git a/pkgs/development/coq-modules/Perennial/default.nix b/pkgs/development/coq-modules/Perennial/default.nix
new file mode 100644
index 000000000000..b53680fd7ba8
--- /dev/null
+++ b/pkgs/development/coq-modules/Perennial/default.nix
@@ -0,0 +1,75 @@
+{
+  coq,
+  coq-record-update,
+  coq-tactical,
+  coqutil,
+  iris,
+  iris-named-props,
+  lib,
+  mkCoqDerivation,
+  stdpp,
+  version ? null,
+}:
+
+mkCoqDerivation {
+  pname = "Perennial";
+  owner = "mit-pdos";
+
+  inherit version;
+  displayVersion.Perennial = v: "unstable-${v}";
+  defaultVersion =
+    with lib.versions;
+    lib.switch coq.version [
+      {
+        case = range "8.16" "8.20";
+        out = "2024-12-16";
+      }
+    ] null;
+
+  release."2024-12-16" = {
+    rev = "e28f1b537cd138210190d3ec5c384acb5d67db78";
+    sha256 = "sha256-fQul9Do/iOK+tBCtb4umcwbC2AxteAGbwDzhXsXoSMQ=";
+  };
+
+  preConfigure =
+    let
+      mkCoqLibReplaceStr = drv: name: "-Q ${drv}/lib/coq/${coq.coq-version}/user-contrib/${name} ";
+    in
+    ''
+      substituteInPlace _CoqProject \
+        --replace-fail '-Q external/stdpp/stdpp ' "${mkCoqLibReplaceStr stdpp stdpp.pname}" \
+        --replace-fail '-Q external/stdpp/stdpp_unstable ' "${mkCoqLibReplaceStr stdpp stdpp.pname}" \
+        --replace-fail '-Q external/stdpp/stdpp_bitvector ' "${mkCoqLibReplaceStr stdpp stdpp.pname}" \
+        --replace-fail '-Q external/iris/iris ' "${mkCoqLibReplaceStr iris iris.pname}" \
+        --replace-fail '-Q external/iris/iris_deprecated ' "${mkCoqLibReplaceStr iris iris.pname}" \
+        --replace-fail '-Q external/iris/iris_unstable ' "${mkCoqLibReplaceStr iris iris.pname}" \
+        --replace-fail '-Q external/iris/iris_heap_lang ' "${mkCoqLibReplaceStr iris iris.pname}" \
+        --replace-fail '-Q external/coqutil/src/coqutil ' "${mkCoqLibReplaceStr coqutil coqutil.pname}" \
+        --replace-fail '-Q external/record-update/src ' "${mkCoqLibReplaceStr coq-record-update "RecordUpdate"}" \
+        --replace-fail '-Q external/coq-tactical/src ' "${mkCoqLibReplaceStr coq-tactical "Tactical"}" \
+        --replace-fail '-Q external/iris-named-props/src ' "${mkCoqLibReplaceStr iris-named-props "iris_named_props"}"
+    '';
+
+  makeFlags = [ "TIMED=false" ];
+
+  propagatedBuildInputs = [
+    coq-record-update
+    coq-tactical
+    coqutil
+    iris
+    iris-named-props
+    stdpp
+  ];
+
+  installPhase = ''
+    COQLIB=$out/lib/coq/${coq.coq-version}
+    mkdir -p $COQLIB/user-contrib/Perennial
+    cp -pR src/* $COQLIB/user-contrib/Perennial
+  '';
+
+  meta = {
+    description = "Verifying concurrent crash-safe systems";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ stepbrobd ];
+  };
+}
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index 87bf3a7b7a7f..600954f6ed76 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -137,6 +137,7 @@ let
       paco = callPackage ../development/coq-modules/paco {};
       paramcoq = callPackage ../development/coq-modules/paramcoq {};
       parsec = callPackage ../development/coq-modules/parsec {};
+      Perennial = callPackage ../development/coq-modules/Perennial {};
       pocklington = callPackage ../development/coq-modules/pocklington {};
       QuickChick = callPackage ../development/coq-modules/QuickChick {};
       reglang = callPackage ../development/coq-modules/reglang {};
