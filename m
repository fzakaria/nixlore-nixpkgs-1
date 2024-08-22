From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitopper: init at 0.0.16
Date: Thu, 22 Aug 2024 09:54:10 +0000
Message-ID: <336510.patch.fa62a40582a0@nixpkgs.nixlore.dev>
In-Reply-To: <336510@nixpkgs.nixlore.dev>
References: <336510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336510/commits/fa62a40582a0344246a71967dddccec8020331f7
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitopper/package.nix | 54 ++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitopper/package.nix

diff --git a/pkgs/by-name/gi/gitopper/package.nix b/pkgs/by-name/gi/gitopper/package.nix
new file mode 100644
index 000000000000..442a706ad7f9
--- /dev/null
+++ b/pkgs/by-name/gi/gitopper/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  git,
+  makeWrapper,
+}:
+let
+  pname = "gitopper";
+  version = "0.0.16";
+in
+buildGoModule {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "miekg";
+    repo = "gitopper";
+    rev = "v${version}";
+    hash = "sha256-EAOC54VtGx6axfty5m8JOebcayINTy4cP4NBo5+ioLk=";
+  };
+
+  ldflags = [ "-X main.Version=${version}" ];
+
+  vendorHash = "sha256-sxeN7nbNTGfD8ZgNQiEQdYl11rhOvPP8UrnYXs9Ljhc=";
+
+  nativeCheckInputs = [
+    makeWrapper
+    git
+  ];
+
+  checkFlags =
+    let
+      # Skip tests that does not works well inside an isolated environment
+      skippedTests = [
+        "TestInitialGitCheckout"
+        "TestHash"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
+  postInstall = ''
+    wrapProgram $out/bin/gitopper \
+      --suffix PATH : ${lib.makeBinPath [ git ]}
+  '';
+
+  meta = {
+    description = "Gitops for non-Kubernetes folks";
+    homepage = "https://github.com/miekg/gitopper/";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
+    mainProgram = "gitopper";
+  };
+}
