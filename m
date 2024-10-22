From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: move to by-name (#350402)
Date: Tue, 22 Oct 2024 08:29:36 +0000
Message-ID: <350424.patch.362a5bdeada1@nixpkgs.nixlore.dev>
In-Reply-To: <350424@nixpkgs.nixlore.dev>
References: <350424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350424/commits/362a5bdeada158f52e73c7cb836c1a2ca1cf5b12
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
(cherry picked from commit 8478b0738d4acad31990ed4ea3d6446e12fd7511)
---
 pkgs/by-name/ta/tailscale/package.nix | 88 +++++++++++++++++++++++++++
 pkgs/servers/tailscale/default.nix    | 88 ---------------------------
 pkgs/top-level/all-packages.nix       |  4 --
 3 files changed, 88 insertions(+), 92 deletions(-)
 create mode 100644 pkgs/by-name/ta/tailscale/package.nix
 delete mode 100644 pkgs/servers/tailscale/default.nix

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
new file mode 100644
index 000000000000..cdf5a17c8009
--- /dev/null
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -0,0 +1,88 @@
+{ lib
+, stdenv
+, buildGo123Module
+, fetchFromGitHub
+, fetchpatch
+, makeWrapper
+, getent
+, iproute2
+, iptables
+, shadow
+, procps
+, nixosTests
+, installShellFiles
+}:
+
+let
+  version = "1.76.1";
+in
+buildGo123Module {
+  pname = "tailscale";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "tailscale";
+    repo = "tailscale";
+    rev = "v${version}";
+    hash = "sha256-tuD7GlBZdXPORZkBISp9QDj592a1OX3T+EVysuG+xWw=";
+  };
+
+  patches = [
+    # Fix "tailscale ssh" when built with ts_include_cli tag
+    # https://github.com/tailscale/tailscale/pull/12109
+    (fetchpatch {
+      url = "https://github.com/tailscale/tailscale/commit/325ca13c4549c1af58273330744d160602218af9.patch";
+      hash = "sha256-SMwqZiGNVflhPShlHP+7Gmn0v4b6Gr4VZGIF/oJAY8M=";
+    })
+  ];
+
+  vendorHash = "sha256-xCZ6YMJ0fqVzO+tKbCzF0ftV05NOB+lJbJBovLqlrtQ=";
+
+  nativeBuildInputs = lib.optionals stdenv.isLinux [ makeWrapper ] ++ [ installShellFiles ];
+
+  CGO_ENABLED = 0;
+
+  subPackages = [ "cmd/tailscaled" ];
+
+  ldflags = [
+    "-w"
+    "-s"
+    "-X tailscale.com/version.longStamp=${version}"
+    "-X tailscale.com/version.shortStamp=${version}"
+  ];
+
+  tags = [
+    "ts_include_cli"
+  ];
+
+  doCheck = false;
+
+  postInstall = ''
+    ln -s $out/bin/tailscaled $out/bin/tailscale
+  '' + lib.optionalString stdenv.isLinux ''
+    wrapProgram $out/bin/tailscaled \
+      --prefix PATH : ${lib.makeBinPath [ iproute2 iptables getent shadow ]} \
+      --suffix PATH : ${lib.makeBinPath [ procps ]}
+    sed -i -e "s#/usr/sbin#$out/bin#" -e "/^EnvironmentFile/d" ./cmd/tailscaled/tailscaled.service
+    install -D -m0444 -t $out/lib/systemd/system ./cmd/tailscaled/tailscaled.service
+  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    local INSTALL="$out/bin/tailscale"
+    installShellCompletion --cmd tailscale \
+      --bash <($out/bin/tailscale completion bash) \
+      --fish <($out/bin/tailscale completion fish) \
+      --zsh <($out/bin/tailscale completion zsh)
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) headscale;
+  };
+
+  meta = with lib; {
+    homepage = "https://tailscale.com";
+    description = "Node agent for Tailscale, a mesh VPN built on WireGuard";
+    changelog = "https://github.com/tailscale/tailscale/releases/tag/v${version}";
+    license = licenses.bsd3;
+    mainProgram = "tailscale";
+    maintainers = with maintainers; [ mbaillie jk mfrw pyrox0 ];
+  };
+}
diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
deleted file mode 100644
index 1c3a41d877d4..000000000000
--- a/pkgs/servers/tailscale/default.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{ lib
-, stdenv
-, buildGoModule
-, fetchFromGitHub
-, fetchpatch
-, makeWrapper
-, getent
-, iproute2
-, iptables
-, shadow
-, procps
-, nixosTests
-, installShellFiles
-}:
-
-let
-  version = "1.76.1";
-in
-buildGoModule {
-  pname = "tailscale";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "tailscale";
-    repo = "tailscale";
-    rev = "v${version}";
-    hash = "sha256-tuD7GlBZdXPORZkBISp9QDj592a1OX3T+EVysuG+xWw=";
-  };
-
-  patches = [
-    # Fix "tailscale ssh" when built with ts_include_cli tag
-    # https://github.com/tailscale/tailscale/pull/12109
-    (fetchpatch {
-      url = "https://github.com/tailscale/tailscale/commit/325ca13c4549c1af58273330744d160602218af9.patch";
-      hash = "sha256-SMwqZiGNVflhPShlHP+7Gmn0v4b6Gr4VZGIF/oJAY8M=";
-    })
-  ];
-
-  vendorHash = "sha256-xCZ6YMJ0fqVzO+tKbCzF0ftV05NOB+lJbJBovLqlrtQ=";
-
-  nativeBuildInputs = lib.optionals stdenv.isLinux [ makeWrapper ] ++ [ installShellFiles ];
-
-  CGO_ENABLED = 0;
-
-  subPackages = [ "cmd/tailscaled" ];
-
-  ldflags = [
-    "-w"
-    "-s"
-    "-X tailscale.com/version.longStamp=${version}"
-    "-X tailscale.com/version.shortStamp=${version}"
-  ];
-
-  tags = [
-    "ts_include_cli"
-  ];
-
-  doCheck = false;
-
-  postInstall = ''
-    ln -s $out/bin/tailscaled $out/bin/tailscale
-  '' + lib.optionalString stdenv.isLinux ''
-    wrapProgram $out/bin/tailscaled \
-      --prefix PATH : ${lib.makeBinPath [ iproute2 iptables getent shadow ]} \
-      --suffix PATH : ${lib.makeBinPath [ procps ]}
-    sed -i -e "s#/usr/sbin#$out/bin#" -e "/^EnvironmentFile/d" ./cmd/tailscaled/tailscaled.service
-    install -D -m0444 -t $out/lib/systemd/system ./cmd/tailscaled/tailscaled.service
-  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    local INSTALL="$out/bin/tailscale"
-    installShellCompletion --cmd tailscale \
-      --bash <($out/bin/tailscale completion bash) \
-      --fish <($out/bin/tailscale completion fish) \
-      --zsh <($out/bin/tailscale completion zsh)
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests) headscale;
-  };
-
-  meta = with lib; {
-    homepage = "https://tailscale.com";
-    description = "Node agent for Tailscale, a mesh VPN built on WireGuard";
-    changelog = "https://github.com/tailscale/tailscale/releases/tag/v${version}";
-    license = licenses.bsd3;
-    mainProgram = "tailscale";
-    maintainers = with maintainers; [ mbaillie jk mfrw pyrox0 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c0d2930d54dd..66b673e36430 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26595,10 +26595,6 @@ with pkgs;
 
   systemd-journal2gelf = callPackage ../tools/system/systemd-journal2gelf { };
 
-  tailscale = callPackage ../servers/tailscale {
-    buildGoModule = buildGo123Module;
-  };
-
   tailscale-systray = callPackage ../applications/misc/tailscale-systray { };
 
   tailspin = callPackage ../tools/misc/tailspin { };
