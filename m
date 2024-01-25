From: "Krzysztof Nazarewski" <gpg@kdn.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] netmaker: 0.21.2 -> unstable-2024-01-26
Date: Thu, 25 Jan 2024 13:36:39 +0000
Message-ID: <283768.patch.8e29cbf5be74@nixpkgs.nixlore.dev>
In-Reply-To: <283768@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768/commits/8e29cbf5be74f5f8c3b067832058a6956c7c6d65
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses the fork because the SSO feature wouldn't work without it.
Can be switched to upstream after following PR lands in a release:
 https://github.com/gravitl/netclient/pull/682
---
 .../networking/netmaker/default.nix           | 45 --------------
 pkgs/by-name/ne/netmaker/package.nix          | 62 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +-
 3 files changed, 63 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/applications/networking/netmaker/default.nix
 create mode 100644 pkgs/by-name/ne/netmaker/package.nix

diff --git a/pkgs/applications/networking/netmaker/default.nix b/pkgs/applications/networking/netmaker/default.nix
deleted file mode 100644
index c2967e0f3588..000000000000
--- a/pkgs/applications/networking/netmaker/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ buildGoModule
-, fetchFromGitHub
-, installShellFiles
-, lib
-, libglvnd
-, pkg-config
-, subPackages ? ["." "netclient"]
-, xorg
-}:
-
-buildGoModule rec {
-  pname = "netmaker";
-  version = "0.21.2";
-
-  src = fetchFromGitHub {
-    owner = "gravitl";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-0KyBRIMXGqg4MdTyN3Kw1rVbZ7ULlfW6M9DSfAUQF8A=";
-  };
-
-  vendorHash = "sha256-B9r+p9kL/8h5qGmJ2WChnU3qKFf9z76YFqn6M2dXsDg=";
-
-  inherit subPackages;
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    libglvnd
-    xorg.libX11
-    xorg.libXcursor
-    xorg.libXi
-    xorg.libXinerama
-    xorg.libXrandr
-  ];
-
-  meta = with lib; {
-    description = "WireGuard automation from homelab to enterprise";
-    homepage = "https://netmaker.io";
-    changelog = "https://github.com/gravitl/netmaker/-/releases/v${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ urandom qjoly ];
-    mainProgram = "netmaker";
-  };
-}
diff --git a/pkgs/by-name/ne/netmaker/package.nix b/pkgs/by-name/ne/netmaker/package.nix
new file mode 100644
index 000000000000..6beb3c5cf352
--- /dev/null
+++ b/pkgs/by-name/ne/netmaker/package.nix
@@ -0,0 +1,62 @@
+{ lib
+, fetchFromGitHub
+, buildGoModule
+, installShellFiles
+, nix-update-script
+, withServer ? true
+, withCLI ? false
+, isPro ? false
+, ...
+}:
+buildGoModule rec {
+  pname = lib.concatStringsSep "-" (
+    lib.optional withServer "netmaker"
+    ++ lib.optional (!withServer && withCLI) "nmctl"
+    ++ lib.optional isPro "pro"
+  );
+
+  version = "unstable-2024-01-26";
+
+  src = fetchFromGitHub {
+    # TODO: switch to upstream (gravitl) after https://github.com/gravitl/netmaker/pull/2785
+    owner = "nazarewk";
+    repo = "netmaker";
+    rev = "36ffc395eaff2c6e66fc6e17034329292541ca52";
+    hash = "sha256-P19fGDMFKjiR5LP1kQitTVMLKYiPs0z3ICZaIFfgRzQ=";
+    postFetch = lib.optionalString (!isPro) ''
+      # $out/pro holds propertiary licensed code and main_ee.go uses it with correct build flag.
+      rm -r $out/pro
+      rm $out/main_ee.go
+    '';
+  };
+  vendorHash = "sha256-t7g6Tozq/QLq0/5bpXNDCJrOPTjMlvcDUaD6EGqII3Y=";
+
+  subPackages = lib.optional withServer "."
+    ++ lib.optional withCLI "cli";
+
+  CGO_ENABLED = true;
+  tags = lib.optional isPro "ee";
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = lib.optionalString withCLI ''
+    mv $out/bin/{cli,nmctl}
+
+    installShellCompletion --cmd nmctl \
+      --bash <($out/bin/nmctl completion bash) \
+      --fish <($out/bin/nmctl completion fish) \
+      --zsh <($out/bin/nmctl completion zsh)
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=fix-sso" ]; };
+  meta = {
+    description = "WireGuard automation from homelab to enterprise - ${if isPro then "Professional" else "Community"} Edition";
+    homepage = "https://netmaker.io";
+    changelog = "https://github.com/gravitl/netmaker/-/releases/v${version}";
+    license = if isPro then lib.licenses.unfree else lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ urandom qjoly nazarewk ];
+    mainProgram = if withCLI && !withServer then "nmctl" else "netmaker";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef7ee1bd9ebd..776af1ee9726 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33988,8 +33988,7 @@ with pkgs;
 
   nerd-font-patcher = callPackage ../applications/misc/nerd-font-patcher { };
 
-  netmaker = callPackage ../applications/networking/netmaker {subPackages = ["."];};
-  netmaker-full = callPackage ../applications/networking/netmaker { };
+  netmaker-full = callPackage ../by-name/ne/netmaker/package.nix { withServer = true; withCLI = true; };
 
   newsflash = callPackage ../applications/networking/feedreaders/newsflash {
     webkitgtk = webkitgtk_6_0;
