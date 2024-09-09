From: "definfo" <hjsdbb1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] coqPackages.CertiGraph: init at 8.19
Date: Mon, 09 Sep 2024 16:19:00 +0000
Message-ID: <340810.patch.d984a583e12b@nixpkgs.nixlore.dev>
In-Reply-To: <340810@nixpkgs.nixlore.dev>
References: <340810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340810/commits/d984a583e12b56295cf87e4e0eb992dcbf2999ed
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/CertiGraph/default.nix        | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/development/coq-modules/CertiGraph/default.nix

diff --git a/pkgs/development/coq-modules/CertiGraph/default.nix b/pkgs/development/coq-modules/CertiGraph/default.nix
new file mode 100644
index 000000000000..0d2a22193944
--- /dev/null
+++ b/pkgs/development/coq-modules/CertiGraph/default.nix
@@ -0,0 +1,36 @@
+{
+  coq,
+  mkCoqDerivation,
+  stdenv,
+  lib,
+  compcert,
+  VST,
+  version ? null,
+}:
+
+mkCoqDerivation {
+  pname = "Certigraph";
+  owner = "Certigraph";
+
+  inherit version;
+  defaultVersion = with lib.versions;
+    lib.switch [ coq.coq-version compcert.version VST.version ] [
+      { cases = [ "8.19" "3.14" "2.14" ]; out = "live"; }
+      { cases = [ (range "8.14" "8.16") "3.14" (isGe "2.8") ]; out = "CPS-Coq8.16"; }
+    ] null;
+  release."live" = {
+    rev = "a2db4cf823730a104ddbde7f170627a47fc2f1b7";
+    sha256 = "sha256-Bg1f8RHwXhaX0Fu1hM++MMGwfUE27pRZEKX2Zs6UPvI=";
+  };
+
+  propagatedBuildInputs = [ compcert VST ];
+
+  makeFlags = lib.optional stdenv.is32bit [ "BITSIZE=32" ];
+
+  meta = {
+    description = "A library for verifying graph-manipulating programs";
+    homepage = "https://github.com/Salamari/CertiGraph";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ definfo ];
+  };
+}
