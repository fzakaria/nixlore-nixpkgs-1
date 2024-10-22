From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: move to by-name
Date: Tue, 22 Oct 2024 04:51:49 +0000
Message-ID: <350402.patch.e3f2adf1dbed@nixpkgs.nixlore.dev>
In-Reply-To: <350402@nixpkgs.nixlore.dev>
References: <350402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350402/commits/e3f2adf1dbed262269632e8bdbf44cd9ff5f6c1a
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/ta/tailscale/package.nix | 93 +++++++++++++++++++++++++++
 pkgs/servers/tailscale/default.nix    | 93 ---------------------------
 pkgs/top-level/all-packages.nix       |  4 --
 3 files changed, 93 insertions(+), 97 deletions(-)
 create mode 100644 pkgs/by-name/ta/tailscale/package.nix
 delete mode 100644 pkgs/servers/tailscale/default.nix

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
new file mode 100644
index 000000000000..5e1b6a9babe8
--- /dev/null
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -0,0 +1,93 @@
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
+, tailscale-nginx-auth
+}:
+
+let
+  version = "1.76.1";
+in
+buildGo123Module {
+  pname = "tailscale";
+  inherit version;
+
+  outputs = [ "out" "derper" ];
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
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ makeWrapper ] ++ [ installShellFiles ];
+
+  CGO_ENABLED = 0;
+
+  subPackages = [ "cmd/derper" "cmd/tailscaled" ];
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
+    moveToOutput "bin/derper" "$derper"
+  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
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
+    inherit tailscale-nginx-auth;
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
index 466e4b93c63a..000000000000
--- a/pkgs/servers/tailscale/default.nix
+++ /dev/null
@@ -1,93 +0,0 @@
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
-, tailscale-nginx-auth
-}:
-
-let
-  version = "1.76.1";
-in
-buildGoModule {
-  pname = "tailscale";
-  inherit version;
-
-  outputs = [ "out" "derper" ];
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
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ makeWrapper ] ++ [ installShellFiles ];
-
-  CGO_ENABLED = 0;
-
-  subPackages = [ "cmd/derper" "cmd/tailscaled" ];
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
-    moveToOutput "bin/derper" "$derper"
-  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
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
-    inherit tailscale-nginx-auth;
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
index 982de17fe824..017cc72c257a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25148,10 +25148,6 @@ with pkgs;
 
   systemd-journal2gelf = callPackage ../tools/system/systemd-journal2gelf { };
 
-  tailscale = callPackage ../servers/tailscale {
-    buildGoModule = buildGo123Module;
-  };
-
   tailscale-systray = callPackage ../applications/misc/tailscale-systray { };
 
   tailspin = callPackage ../tools/misc/tailspin { };
