From: "George Macon" <george@themacons.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cwtch: init at 0.1.3
Date: Mon, 17 Jun 2024 00:40:51 +0000
Message-ID: <320396.patch.a53505b4523b@nixpkgs.nixlore.dev>
In-Reply-To: <320396@nixpkgs.nixlore.dev>
References: <320396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320396/commits/a53505b4523bc844f0aac012a2088e90ef18d2c0
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cw/cwtch/package.nix | 52 +++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/cw/cwtch/package.nix

diff --git a/pkgs/by-name/cw/cwtch/package.nix b/pkgs/by-name/cw/cwtch/package.nix
new file mode 100644
index 000000000000..bd0b0d836b48
--- /dev/null
+++ b/pkgs/by-name/cw/cwtch/package.nix
@@ -0,0 +1,52 @@
+{
+  buildGoModule,
+  fetchgit,
+  lib,
+}:
+buildGoModule rec {
+  pname = "libcwtch";
+  version = "0.1.3";
+  # This Gitea instance has archive downloads disabled, so: fetchgit
+  src = fetchgit {
+    url = "https://git.openprivacy.ca/cwtch.im/autobindings.git";
+    rev = "v${version}";
+    hash = "sha256-Gp6JnyjKChB7w0fUHkreu81QRXQ3YdMb2ReD/VCkVOE=";
+  };
+
+  vendorHash = "sha256-UgG/yjupUFrfjPZ4E+OM1VsWi9MuMuHxcZ4yvz+q/Y0=";
+  overrideModAttrs = (
+    old: {
+      preBuild = ''
+        make lib.go
+      '';
+    }
+  );
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail '$(shell git describe --tags)' v${version} \
+      --replace-fail '$(shell git log -1 --format=%cd --date=format:%G-%m-%d-%H-%M)' 1980-01-01-00-00
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    make linux
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -D build/linux/libCwtch.h -t $out/include
+    install -D build/linux/libCwtch.*.so $out/lib/libCwtch.so
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Decentralized, privacy-preserving, multi-party messaging protocol";
+    homepage = "https://cwtch.im/";
+    changelog = "https://docs.cwtch.im/changelog";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.gmacon ];
+  };
+}
