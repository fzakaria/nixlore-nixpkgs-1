From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcp: init at 0.9.2
Date: Fri, 14 Feb 2025 19:55:32 +0000
Message-ID: <361923.c2660152688@nixpkgs.nixlore.dev>
In-Reply-To: <361923@nixpkgs.nixlore.dev>
References: <361923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361923#issuecomment-2660152688
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some suggestions:
```diff
diff --git a/pkgs/by-name/qc/qcp/package.nix b/pkgs/by-name/qc/qcp/package.nix
index 89ac71723a12..ae84c97df689 100644
--- a/pkgs/by-name/qc/qcp/package.nix
+++ b/pkgs/by-name/qc/qcp/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
-  fetchFromGitHub,
   rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -10,31 +12,40 @@ rustPlatform.buildRustPackage rec {
 
   src = fetchFromGitHub {
     owner = "crazyscot";
-    repo = pname;
-    rev = "v${version}";
+    repo = "qcp";
+    tag = "v${version}";
     hash = "sha256-9nJ01OPAU60veLpL2BlSSUTMu/xdUBDVkV0YEFNQ3FU=";
   };
 
-  cargoHash = "sha256-7LfwJa64ZUE0i8/bMecMoxzykJvuINzXctopyh4Qlak=";
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-vVlwhXaCumgwTcHjnGwD6mi+ZtZvqmtCWukQaPBQcsA=";
+
+  postInstall = ''
+    install -Dm644 $src/misc/qcp.1 $out/share/man/man1/qcp.1
+    install -Dm644 $src/misc/qcp_config.5 $out/share/man/man5/qcp_config.5
+    install -Dm644 $src/misc/20-qcp.conf $out/etc/sysctl.d/20-qcp.conf
+    install -Dm644 $src/misc/qcp.conf $out/etc/qcp.conf
+    install -Dm644 $src/README.md $out/share/doc/qcp/README.md
+    install -Dm644 $src/LICENSE $out/share/doc/qcp/LICENSE
+  '';
 
   checkFlags = [
     # SSH home directory tests will not work in nix sandbox
     "--skip=config::ssh::includes::test::home_dir"
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script {};
+
   meta = {
-    description = "The QUIC Copier (qcp) is an experimental high-performance remote file copy utility for long-distance internet connections.";
+    description = "Experimental high-performance remote file copy utility for long-distance internet connections";
     homepage = "https://github.com/crazyscot/qcp";
-    license = lib.licenses.agpl3Only;
+    changelog = "https://github.com/crazyscot/qcp/releases/tag/v{version}";
+    license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ poptart ];
+    mainProgram = "qcp";
   };
-
-  postInstall = ''
-    install -Dm644 $src/misc/qcp.1 $out/share/man/man1/qcp.1
-    install -Dm644 $src/misc/qcp_config.5 $out/share/man/man5/qcp_config.5
-    install -Dm644 $src/misc/20-qcp.conf $out/etc/sysctl.d/20-qcp.conf
-    install -Dm644 $src/misc/qcp.conf $out/etc/qcp.conf
-    install -Dm644 $src/README.md $out/share/doc/qcp/README.md
-    install -Dm644 $src/LICENSE $out/share/doc/qcp/LICENSE
-  '';
 }
```
