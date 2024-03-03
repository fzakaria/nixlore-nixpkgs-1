From: "traxys" <quentin+dev@familleboyer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldap-auth-sh: init at unstable-2019-02-23
Date: Sun, 03 Mar 2024 13:07:44 +0000
Message-ID: <293008.patch.01f523d7d3fd@nixpkgs.nixlore.dev>
In-Reply-To: <293008@nixpkgs.nixlore.dev>
References: <293008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293008/commits/01f523d7d3fd6b84f66bf00e41826777f8e361e5
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ld/ldap-auth-sh/package.nix | 46 ++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ld/ldap-auth-sh/package.nix

diff --git a/pkgs/by-name/ld/ldap-auth-sh/package.nix b/pkgs/by-name/ld/ldap-auth-sh/package.nix
new file mode 100644
index 000000000000..46954ef3a439
--- /dev/null
+++ b/pkgs/by-name/ld/ldap-auth-sh/package.nix
@@ -0,0 +1,46 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, makeWrapper
+, curlFull
+, openldap
+, coreutils
+, gnused
+, gnugrep
+}:
+
+stdenv.mkDerivation {
+  pname = "ldap-auth-sh";
+  version = "unstable-2019-02-23";
+
+  src = fetchFromGitHub {
+    owner = "bob1de";
+    repo = "ldap-auth-sh";
+    rev = "819f9233116e68b5af5a5f45167bcbb4ed412ed4";
+    hash = "sha256-+QjRP5SKUojaCv3lZX2Kv3wkaNvpWFd97phwsRlhroY=";
+  };
+
+  dontBuild = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp ldap-auth.sh $out/bin/ldap-auth
+    wrapProgram $out/bin/ldap-auth \
+      --prefix PATH : ${lib.makeBinPath [curlFull openldap coreutils gnused gnugrep]}
+
+    runHook postInstallInstall
+  '';
+
+  meta = with lib; {
+    description = "A simple but configurable shell script to authenticate against LDAP";
+    homepage = "https://github.com/bob1de/ldap-auth-sh";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ traxys ];
+    mainProgram = "ldap-auth-sh";
+    platforms = platforms.all;
+  };
+}
