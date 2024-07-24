From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnut: init at 0-unstable-2024-07-24
Date: Wed, 24 Jul 2024 03:19:59 +0000
Message-ID: <329566.patch.aeaf3c0cecb0@nixpkgs.nixlore.dev>
In-Reply-To: <329566@nixpkgs.nixlore.dev>
References: <329566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329566/commits/aeaf3c0cecb0ecd90b91a019c588b77a2b9ec5ad
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pn/pnut/package.nix | 36 ++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/pn/pnut/package.nix

diff --git a/pkgs/by-name/pn/pnut/package.nix b/pkgs/by-name/pn/pnut/package.nix
new file mode 100644
index 000000000000..5f849f11c8c6
--- /dev/null
+++ b/pkgs/by-name/pn/pnut/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  gccStdenv,
+  fetchFromGitHub,
+}:
+
+gccStdenv.mkDerivation {
+  pname = "pnut";
+  version = "0-unstable-2024-10-20";
+
+  src = fetchFromGitHub {
+    owner = "udem-dlteam";
+    repo = "pnut";
+    rev = "f30d6fda77339ae57f480c0086660a01fde003f6";
+    hash = "sha256-UQ+6MbTrxMgL5h2kK19X5wxhFQ3FSBvtCWA/RQw8CvU=";
+  };
+
+  doCheck = false; # test suite missing cc.sh and not failing on error
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 build/pnut-sh $out/bin/pnut
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "C compiler written in POSIX shell and generating POSIX shell scripts";
+    homepage = "https://pnut.sh";
+    license = lib.licenses.bsd2;
+    mainProgram = "pnut";
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.unix;
+  };
+}
