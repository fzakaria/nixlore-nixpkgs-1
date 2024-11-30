From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warewulf: init at 4.5.8
Date: Sat, 30 Nov 2024 12:35:36 +0000
Message-ID: <360400.patch.9c2bd1051664@nixpkgs.nixlore.dev>
In-Reply-To: <360400@nixpkgs.nixlore.dev>
References: <360400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360400/commits/9c2bd105166447918547f482be5250e92425f781
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/warewulf/package.nix | 48 ++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/wa/warewulf/package.nix

diff --git a/pkgs/by-name/wa/warewulf/package.nix b/pkgs/by-name/wa/warewulf/package.nix
new file mode 100644
index 000000000000..07a5e022a0d9
--- /dev/null
+++ b/pkgs/by-name/wa/warewulf/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  pkg-config,
+  gpgme,
+}:
+
+buildGoModule rec {
+  pname = "warewulf";
+  version = "4.5.8";
+
+  src = fetchFromGitHub {
+    owner = "warewulf";
+    repo = "warewulf";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-PjbPho4MVnXtIEKu4sIlReZ5j+K8FaDVzTnFYO6FXVQ=";
+  };
+
+  vendorHash = "sha256-nfMqCm/y3Nj+8sasoqNQcG1dKymsyBqz3Swe0l+gS18=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ gpgme ];
+
+  preBuild = ''
+    make config
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+    "-X main.revision=${src.rev}"
+  ];
+
+  # Tests require containers running
+  doCheck = false;
+
+  meta = {
+    description = "Stateless and diskless container operating system provisioning system";
+    changelog = "https://github.com/warewulf/warewulf/blob/v${version}/CHANGELOG.md";
+    homepage = "https://warewulf.org";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ onny ];
+    platforms = lib.platforms.unix;
+  };
+}
