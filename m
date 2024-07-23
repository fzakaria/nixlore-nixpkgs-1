From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] apx: move to pkgs/by-name
Date: Tue, 23 Jul 2024 21:49:10 +0000
Message-ID: <329514.patch.4eef2a3d43e4@nixpkgs.nixlore.dev>
In-Reply-To: <329514@nixpkgs.nixlore.dev>
References: <329514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329514/commits/4eef2a3d43e42855a495f76cfaafebe1d90d0b9a
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apx/package.nix               | 60 +++++++++++++++++++
 pkgs/tools/package-management/apx/default.nix | 60 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 60 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/by-name/ap/apx/package.nix
 delete mode 100644 pkgs/tools/package-management/apx/default.nix

diff --git a/pkgs/by-name/ap/apx/package.nix b/pkgs/by-name/ap/apx/package.nix
new file mode 100644
index 000000000000..1e161b805e94
--- /dev/null
+++ b/pkgs/by-name/ap/apx/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  distrobox,
+  podman,
+}:
+
+buildGoModule rec {
+  pname = "apx";
+  version = "2.4.2";
+
+  src = fetchFromGitHub {
+    owner = "Vanilla-OS";
+    repo = "apx";
+    rev = "v${version}";
+    hash = "sha256-X6nphUzJc/R3Egw09eRQbza1QebpLGsMIfV7BpLOXTc=";
+  };
+
+  vendorHash = "sha256-hGi+M5RRUL2oyxFGVeR0sum93/CA+FGYy0m4vDmlXTc=";
+
+  # podman needed for apx to not error when building shell completions
+  nativeBuildInputs = [ installShellFiles podman ];
+
+  ldflags = [ "-s" "-w" ];
+
+  postPatch = ''
+    substituteInPlace config/apx.json \
+      --replace-fail "/usr/share/apx/distrobox/distrobox" "${distrobox}/bin/distrobox" \
+      --replace-fail "/usr/share/apx" "$out/bin/apx"
+    substituteInPlace settings/config.go \
+      --replace-fail "/usr/share/apx/" "$out/share/apx/"
+  '';
+
+  postInstall = ''
+    install -Dm444 config/apx.json -t $out/share/apx/
+    installManPage man/man1/*
+    install -Dm444 README.md -t $out/share/docs/apx
+    install -Dm444 COPYING.md $out/share/licenses/apx/LICENSE
+
+    # Create a temp writable home-dir so apx outputs completions without error
+    export HOME=$(mktemp -d)
+    # apx command now works (for completions)
+    # though complains "Error: no such file or directory"
+    installShellCompletion --cmd apx \
+      --bash <($out/bin/apx completion bash) \
+      --fish <($out/bin/apx completion fish) \
+      --zsh <($out/bin/apx completion zsh)
+  '';
+
+  meta = with lib; {
+    description = "Vanilla OS package manager";
+    homepage = "https://github.com/Vanilla-OS/apx";
+    changelog = "https://github.com/Vanilla-OS/apx/releases/tag/v${version}";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ dit7ya chewblacka ];
+    mainProgram = "apx";
+  };
+}
diff --git a/pkgs/tools/package-management/apx/default.nix b/pkgs/tools/package-management/apx/default.nix
deleted file mode 100644
index 1e161b805e94..000000000000
--- a/pkgs/tools/package-management/apx/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  distrobox,
-  podman,
-}:
-
-buildGoModule rec {
-  pname = "apx";
-  version = "2.4.2";
-
-  src = fetchFromGitHub {
-    owner = "Vanilla-OS";
-    repo = "apx";
-    rev = "v${version}";
-    hash = "sha256-X6nphUzJc/R3Egw09eRQbza1QebpLGsMIfV7BpLOXTc=";
-  };
-
-  vendorHash = "sha256-hGi+M5RRUL2oyxFGVeR0sum93/CA+FGYy0m4vDmlXTc=";
-
-  # podman needed for apx to not error when building shell completions
-  nativeBuildInputs = [ installShellFiles podman ];
-
-  ldflags = [ "-s" "-w" ];
-
-  postPatch = ''
-    substituteInPlace config/apx.json \
-      --replace-fail "/usr/share/apx/distrobox/distrobox" "${distrobox}/bin/distrobox" \
-      --replace-fail "/usr/share/apx" "$out/bin/apx"
-    substituteInPlace settings/config.go \
-      --replace-fail "/usr/share/apx/" "$out/share/apx/"
-  '';
-
-  postInstall = ''
-    install -Dm444 config/apx.json -t $out/share/apx/
-    installManPage man/man1/*
-    install -Dm444 README.md -t $out/share/docs/apx
-    install -Dm444 COPYING.md $out/share/licenses/apx/LICENSE
-
-    # Create a temp writable home-dir so apx outputs completions without error
-    export HOME=$(mktemp -d)
-    # apx command now works (for completions)
-    # though complains "Error: no such file or directory"
-    installShellCompletion --cmd apx \
-      --bash <($out/bin/apx completion bash) \
-      --fish <($out/bin/apx completion fish) \
-      --zsh <($out/bin/apx completion zsh)
-  '';
-
-  meta = with lib; {
-    description = "Vanilla OS package manager";
-    homepage = "https://github.com/Vanilla-OS/apx";
-    changelog = "https://github.com/Vanilla-OS/apx/releases/tag/v${version}";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ dit7ya chewblacka ];
-    mainProgram = "apx";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 413d54d74751..b7bbda849dc0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38636,8 +38636,6 @@ with pkgs;
 
   eiciel = callPackage ../tools/filesystems/eiciel { };
 
-  apx = callPackage ../tools/package-management/apx { };
-
   dpkg = callPackage ../tools/package-management/dpkg { };
 
   dumb = callPackage ../misc/dumb { };
