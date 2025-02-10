From: "Levizor" <levizorri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland-workspaces-tui: 1.0.2 -> 1.1.0
Date: Mon, 10 Feb 2025 14:50:24 +0000
Message-ID: <380916.patch.f62d221cda5b@nixpkgs.nixlore.dev>
In-Reply-To: <380916@nixpkgs.nixlore.dev>
References: <380916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380916/commits/f62d221cda5b336434b665b9fb9ac276c942476c
X-GitHub-Login: Levizor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hy/hyprland-workspaces-tui/package.nix    | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland-workspaces-tui/package.nix b/pkgs/by-name/hy/hyprland-workspaces-tui/package.nix
index 7b90e5d252d8..b4ad6f1ad75c 100644
--- a/pkgs/by-name/hy/hyprland-workspaces-tui/package.nix
+++ b/pkgs/by-name/hy/hyprland-workspaces-tui/package.nix
@@ -4,27 +4,38 @@
   fetchFromGitHub,
   makeWrapper,
   hyprland-workspaces,
+  installShellFiles,
   nix-update-script,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "hyprland-workspaces-tui";
-  version = "1.0.2";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "Levizor";
     repo = "hyprland-workspaces-tui";
     tag = version;
-    hash = "sha256-3QmqoyWmtC4ps8dtIWEoLjzdzKAXOujyz+GgOlo172Q=";
+    hash = "sha256-QMwiBQGAybdL8FaUil6tFzSFg4nN/9mGVoqiDFwGZec=";
   };
 
   useFetchCargoVendor = true;
 
-  cargoHash = "sha256-VjYLqRXJhR8MZD+qcwqgw36Xh0RafJeAnuHzO+pab4s=";
+  cargoHash = "sha256-aT8LfBVOEVUvzgPlBIOXTgT+WXEt3vHMDyCcl9jT5/E=";
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+  ];
 
   buildInputs = [ hyprland-workspaces ];
 
+  postInstall = ''
+    installShellCompletion --cmd hyprland-workspaces-tui \
+      --bash <($out/bin/hyprland-workspaces-tui --completions bash) \
+      --zsh <($out/bin/hyprland-workspaces-tui --completions zsh) \
+      --fish <($out/bin/hyprland-workspaces-tui --completions fish)
+  '';
+
   postFixup = ''
     wrapProgram $out/bin/hyprland-workspaces-tui \
       --suffix PATH : ${lib.makeBinPath [ hyprland-workspaces ]}
