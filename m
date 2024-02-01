From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maddy: 0.7.1 -> unstable-2024-02-14
Date: Thu, 01 Feb 2024 10:12:58 +0000
Message-ID: <285519.patch.19ab78a01032@nixpkgs.nixlore.dev>
In-Reply-To: <285519@nixpkgs.nixlore.dev>
References: <285519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285519/commits/19ab78a01032e196096ae91bc13b46486c1c5e59
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maddy/package.nix | 63 ++++++++++++++++++++++++++++++
 pkgs/servers/maddy/default.nix    | 65 -------------------------------
 pkgs/top-level/all-packages.nix   |  2 -
 3 files changed, 63 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/by-name/ma/maddy/package.nix
 delete mode 100644 pkgs/servers/maddy/default.nix

diff --git a/pkgs/by-name/ma/maddy/package.nix b/pkgs/by-name/ma/maddy/package.nix
new file mode 100644
index 000000000000..145b5cab5b35
--- /dev/null
+++ b/pkgs/by-name/ma/maddy/package.nix
@@ -0,0 +1,63 @@
+{ lib
+, stdenv
+, buildGoModule
+, fetchFromGitHub
+, pam
+, coreutils
+, installShellFiles
+, scdoc
+, nixosTests
+}:
+
+buildGoModule rec {
+  pname = "maddy";
+  version = "unstable-2024-02-14";
+
+  src = fetchFromGitHub {
+    owner = "foxcpp";
+    repo = "maddy";
+    rev = "1d6cd8c35f4c4a1279084ae974ecfcf73a426743";
+    hash = "sha256-wfeWbdMfxlYtLMj+xrgBORfs/MdcaM3tncpNSXi1K9E=";
+  };
+
+  vendorHash = "sha256-Jmo8y4qZYvrk7gpsWpesBw0T2IW5Bb+Irs3ExW/DjUs=";
+
+  tags = [ "libpam" ];
+
+  ldflags = [ "-s" "-w" "-X github.com/foxcpp/maddy.Version=${version}" ];
+
+  subPackages = [ "cmd/maddy" ];
+
+  buildInputs = [ pam ];
+
+  nativeBuildInputs = [ installShellFiles scdoc ];
+
+  postInstall = ''
+    for f in docs/man/*.scd; do
+      local page="docs/man/$(basename "$f" .scd)"
+      scdoc < "$f" > "$page"
+      installManPage "$page"
+    done
+
+    ln -s "$out/bin/maddy" "$out/bin/maddyctl"
+
+    mkdir -p $out/lib/systemd/system
+
+    substitute dist/systemd/maddy.service $out/lib/systemd/system/maddy.service \
+      --replace-fail "/usr/local/bin/maddy" "$out/bin/maddy" \
+      --replace-fail "/bin/kill" "${coreutils}/bin/kill"
+
+    substitute dist/systemd/maddy@.service $out/lib/systemd/system/maddy@.service \
+      --replace-fail "/usr/local/bin/maddy" "$out/bin/maddy" \
+      --replace-fail "/bin/kill" "${coreutils}/bin/kill"
+  '';
+
+  passthru.tests.nixos = nixosTests.maddy;
+
+  meta = with lib; {
+    description = "Composable all-in-one mail server";
+    homepage = "https://maddy.email";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ nickcao onny ];
+  };
+}
diff --git a/pkgs/servers/maddy/default.nix b/pkgs/servers/maddy/default.nix
deleted file mode 100644
index b8f3000904c2..000000000000
--- a/pkgs/servers/maddy/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{ lib
-, stdenv
-, buildGoModule
-, fetchFromGitHub
-, pam
-, coreutils
-, installShellFiles
-, scdoc
-, nixosTests
-}:
-
-buildGoModule rec {
-  pname = "maddy";
-  version = "0.7.1";
-
-  src = fetchFromGitHub {
-    owner = "foxcpp";
-    repo = "maddy";
-    rev = "v${version}";
-    sha256 = "sha256-jVlIjeBvxc82GQn8vW2RqcAErxZqftGj32d+IbBxQxY=";
-  };
-
-  vendorHash = "sha256-bSBk68w6T/Wy5klj5oC/ZW5TqDESG3mW9cIQ3auNmCk=";
-
-  tags = [ "libpam" ];
-
-  ldflags = [ "-s" "-w" "-X github.com/foxcpp/maddy.Version=${version}" ];
-
-  subPackages = [ "cmd/maddy" ];
-
-  buildInputs = [ pam ];
-
-  nativeBuildInputs = [ installShellFiles scdoc ];
-
-  postInstall = ''
-    for f in docs/man/*.scd; do
-      local page="docs/man/$(basename "$f" .scd)"
-      scdoc < "$f" > "$page"
-      installManPage "$page"
-    done
-
-    ln -s "$out/bin/maddy" "$out/bin/maddyctl"
-
-    mkdir -p $out/lib/systemd/system
-
-    substitute dist/systemd/maddy.service $out/lib/systemd/system/maddy.service \
-      --replace "/usr/local/bin/maddy" "$out/bin/maddy" \
-      --replace "/bin/kill" "${coreutils}/bin/kill"
-
-    substitute dist/systemd/maddy@.service $out/lib/systemd/system/maddy@.service \
-      --replace "/usr/local/bin/maddy" "$out/bin/maddy" \
-      --replace "/bin/kill" "${coreutils}/bin/kill"
-  '';
-
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=strict-prototypes";
-
-  passthru.tests.nixos = nixosTests.maddy;
-
-  meta = with lib; {
-    description = "Composable all-in-one mail server";
-    homepage = "https://maddy.email";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ nickcao ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2de3b5d49b3e..65170aac86d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28173,8 +28173,6 @@ with pkgs;
     enableVDO = true;
   };
 
-  maddy = callPackage ../servers/maddy { };
-
   mbelib = callPackage ../development/libraries/audio/mbelib { };
 
   mbpfan = callPackage ../os-specific/linux/mbpfan { };
