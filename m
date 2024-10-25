From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] step-ca: move to pkgs/by-name
Date: Fri, 25 Oct 2024 02:07:02 +0000
Message-ID: <351065.patch.d47ff720e4fc@nixpkgs.nixlore.dev>
In-Reply-To: <351065@nixpkgs.nixlore.dev>
References: <351065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351065/commits/d47ff720e4fc8a8a00427b312fe53fbca2c150c4
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/step-ca/package.nix     | 74 ++++++++++++++++++++++++
 pkgs/tools/security/step-ca/default.nix | 75 -------------------------
 pkgs/top-level/all-packages.nix         |  4 --
 3 files changed, 74 insertions(+), 79 deletions(-)
 create mode 100644 pkgs/by-name/st/step-ca/package.nix
 delete mode 100644 pkgs/tools/security/step-ca/default.nix

diff --git a/pkgs/by-name/st/step-ca/package.nix b/pkgs/by-name/st/step-ca/package.nix
new file mode 100644
index 000000000000..911c479c7189
--- /dev/null
+++ b/pkgs/by-name/st/step-ca/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildGoModule,
+  coreutils,
+  pcsclite,
+  pkg-config,
+  hsmSupport ? true,
+  nixosTests,
+  darwin,
+}:
+
+buildGoModule rec {
+  pname = "step-ca";
+  version = "0.27.5";
+
+  src = fetchFromGitHub {
+    owner = "smallstep";
+    repo = "certificates";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-0KIAO9KPP9Lrrw9IIaRdlmmfJ0mwQK0ne//Zofu3TfE=";
+  };
+
+  vendorHash = "sha256-yi4mbuCaT6ydnZwhqqhqMI7bF6IwHm0UqfR5JM81/Ik=";
+
+  ldflags = [
+    "-w"
+    "-X main.Version=${version}"
+  ];
+
+  nativeBuildInputs = lib.optionals hsmSupport [ pkg-config ];
+
+  buildInputs =
+    lib.optionals (hsmSupport && stdenv.hostPlatform.isLinux) [ pcsclite ]
+    ++ lib.optionals (hsmSupport && stdenv.hostPlatform.isDarwin) [ darwin.apple_sdk.frameworks.PCSC ];
+  postPatch = ''
+    substituteInPlace authority/http_client_test.go --replace-fail 't.Run("SystemCertPool", func(t *testing.T) {' 't.Skip("SystemCertPool", func(t *testing.T) {'
+    substituteInPlace systemd/step-ca.service --replace "/bin/kill" "${coreutils}/bin/kill"
+  '';
+
+  preBuild = ''
+    ${lib.optionalString (!hsmSupport) "export CGO_ENABLED=0"}
+  '';
+
+  postInstall = ''
+    install -Dm444 -t $out/lib/systemd/system systemd/step-ca.service
+  '';
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  # Tests start http servers which need to bind to local addresses:
+  # panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
+  __darwinAllowLocalNetworking = true;
+
+  # Tests need to run in a reproducible order, otherwise they run unreliably on
+  # (at least) x86_64-linux.
+  checkFlags = [ "-p 1" ];
+
+  passthru.tests.step-ca = nixosTests.step-ca;
+
+  meta = with lib; {
+    description = "Private certificate authority (X.509 & SSH) & ACME server for secure automated certificate management, so you can use TLS everywhere & SSO for SSH";
+    homepage = "https://smallstep.com/certificates/";
+    changelog = "https://github.com/smallstep/certificates/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      cmcdragonkai
+      techknowlogick
+    ];
+  };
+}
diff --git a/pkgs/tools/security/step-ca/default.nix b/pkgs/tools/security/step-ca/default.nix
deleted file mode 100644
index d03f4950816e..000000000000
--- a/pkgs/tools/security/step-ca/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  buildGoModule,
-  coreutils,
-  pcsclite,
-  PCSC,
-  pkg-config,
-  hsmSupport ? true,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "step-ca";
-  version = "0.27.5";
-
-  src = fetchFromGitHub {
-    owner = "smallstep";
-    repo = "certificates";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-0KIAO9KPP9Lrrw9IIaRdlmmfJ0mwQK0ne//Zofu3TfE=";
-  };
-
-  vendorHash = "sha256-yi4mbuCaT6ydnZwhqqhqMI7bF6IwHm0UqfR5JM81/Ik=";
-
-  ldflags = [
-    "-w"
-    "-X main.Version=${version}"
-  ];
-
-  nativeBuildInputs = lib.optionals hsmSupport [ pkg-config ];
-
-  buildInputs =
-    lib.optionals (hsmSupport && stdenv.hostPlatform.isLinux) [ pcsclite ]
-    ++ lib.optionals (hsmSupport && stdenv.hostPlatform.isDarwin) [ PCSC ];
-
-  postPatch = ''
-    substituteInPlace authority/http_client_test.go --replace-fail 't.Run("SystemCertPool", func(t *testing.T) {' 't.Skip("SystemCertPool", func(t *testing.T) {'
-    substituteInPlace systemd/step-ca.service --replace "/bin/kill" "${coreutils}/bin/kill"
-  '';
-
-  preBuild = ''
-    ${lib.optionalString (!hsmSupport) "export CGO_ENABLED=0"}
-  '';
-
-  postInstall = ''
-    install -Dm444 -t $out/lib/systemd/system systemd/step-ca.service
-  '';
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
-  # Tests start http servers which need to bind to local addresses:
-  # panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
-  __darwinAllowLocalNetworking = true;
-
-  # Tests need to run in a reproducible order, otherwise they run unreliably on
-  # (at least) x86_64-linux.
-  checkFlags = [ "-p 1" ];
-
-  passthru.tests.step-ca = nixosTests.step-ca;
-
-  meta = with lib; {
-    description = "Private certificate authority (X.509 & SSH) & ACME server for secure automated certificate management, so you can use TLS everywhere & SSO for SSH";
-    homepage = "https://smallstep.com/certificates/";
-    changelog = "https://github.com/smallstep/certificates/releases/tag/v${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      cmcdragonkai
-      techknowlogick
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a83767058ee7..c5f476bd71ce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5881,10 +5881,6 @@ with pkgs;
     callPackage ../tools/misc/steampipe-packages { }
   );
 
-  step-ca = callPackage ../tools/security/step-ca {
-    inherit (darwin.apple_sdk.frameworks) PCSC;
-  };
-
   step-kms-plugin = callPackage ../tools/security/step-kms-plugin { };
 
   string-machine = callPackage ../applications/audio/string-machine { };
