From: "Adrien Langou" <adrien.langou@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add rookeur
Date: Mon, 04 Mar 2024 23:55:01 +0000
Message-ID: <293350.patch.db952cc10587@nixpkgs.nixlore.dev>
In-Reply-To: <293350@nixpkgs.nixlore.dev>
References: <293350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293350/commits/db952cc105875528f3292aa0dc1497b82b44425b
X-GitHub-Login: Rookeur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   |  9 +++++++++
 pkgs/by-name/ol/olvid/package.nix | 33 +++++++++++++++++++++++++++++++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ol/olvid/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8493923b8ed4..90fc7444c98e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16612,6 +16612,15 @@
     githubId = 1312525;
     name = "Rongcui Dong";
   };
+  rookeur = {
+    email = "adrien.langou@hotmail.com";
+    github = "Rookeur";
+    githubId = 57438432;
+    name = "Adrien Langou";
+    keys = [{
+      fingerprint = "3B8F FC41 0094 2CB4 5A2A  7DF2 5A44 DA8F 9071 91B0";
+    }];
+  };
   roosemberth = {
     email = "roosembert.palacios+nixpkgs@posteo.ch";
     matrix = "@roosemberth:orbstheorem.ch";
diff --git a/pkgs/by-name/ol/olvid/package.nix b/pkgs/by-name/ol/olvid/package.nix
new file mode 100644
index 000000000000..49cd8fa275be
--- /dev/null
+++ b/pkgs/by-name/ol/olvid/package.nix
@@ -0,0 +1,33 @@
+{ stdenv, lib, fetchurl, zlib, autoPatchelfHook }:
+
+stdenv.mkDerivation rec {
+  pname = "olvid";
+  version = "1.5.0";
+
+  src = fetchurl {
+    url = "https://static.olvid.io/linux/${pname}-${version}.tar.gz";
+    hash = "sha256-4CkijAlenhht8tyk3nBULaBPE0GBf6DVII699/RmmWI=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    zlib
+  ];
+
+  # sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+    tar xzf olvid-1.5.0.tar.gz -C $out
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.olvid.io";
+    description = "Secure french messanger";
+    platforms = platforms.linux;
+  };
+}
