From: "Matic Rupnik" <m@r.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] helm-sops: init at 20250205-1
Date: Mon, 24 Mar 2025 06:53:37 +0000
Message-ID: <392643.patch.a41b5d7a3a4f@nixpkgs.nixlore.dev>
In-Reply-To: <392643@nixpkgs.nixlore.dev>
References: <392643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392643/commits/a41b5d7a3a4f050d7d144e91ce252664e8836f72
X-GitHub-Login: mrupnikm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |  5 ++++
 pkgs/by-name/he/helm-sops/package.nix | 33 +++++++++++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/he/helm-sops/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0daec873adef..642349c49e4f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16199,6 +16199,11 @@
     githubId = 48406064;
     keys = [ { fingerprint = "6FAD DB43 D5A5 FE52 6835  0943 5B33 79E9 81EF 48B1"; } ];
   };
+  mrupnikm = {
+    github = "mrupnikm";
+    githubId = 93078189;
+    name = "Matic Rupnik";
+  };
   mrVanDalo = {
     email = "contact@ingolf-wagner.de";
     github = "mrVanDalo";
diff --git a/pkgs/by-name/he/helm-sops/package.nix b/pkgs/by-name/he/helm-sops/package.nix
new file mode 100644
index 000000000000..f8e502ee3952
--- /dev/null
+++ b/pkgs/by-name/he/helm-sops/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  helm,
+  sops,
+}:
+
+buildGoModule rec {
+  pname = "helm-sops";
+  version = "20250205-1";
+  src = fetchFromGitHub {
+    owner = "camptocamp";
+    repo = "helm-sops";
+    rev = "20250205-1";
+    sha256 = "sha256-xkHv+PM2acwk9uwAHlVgBbJKhofAU60KJykMEx7Zq8I=";
+  };
+
+  vendorHash = "sha256-jynNpi9XRaLLW1rbvFTgX5CHDoJxagFpx9nGK0F2H0Y=";
+
+  nativeBuildInputs = [
+    helm
+    sops
+  ];
+
+  meta = with lib; {
+    description = "A Helm plugin to encrypt secrets with SOPS";
+    homepage = "https://github.com/camptocamp/helm-sops";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ mrupnikm ];
+  };
+}
