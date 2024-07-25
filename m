From: "CnTeng" <rxsnakepi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kulala-fmt: init at 1.1.0
Date: Thu, 25 Jul 2024 05:40:35 +0000
Message-ID: <329830.patch.e05ca1fd73ba@nixpkgs.nixlore.dev>
In-Reply-To: <329830@nixpkgs.nixlore.dev>
References: <329830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329830/commits/e05ca1fd73ba29e787dc893fa28667953bb68387
X-GitHub-Login: CnTeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kulala-fmt/package.nix | 36 ++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ku/kulala-fmt/package.nix

diff --git a/pkgs/by-name/ku/kulala-fmt/package.nix b/pkgs/by-name/ku/kulala-fmt/package.nix
new file mode 100644
index 000000000000..ed8bfabc8c6e
--- /dev/null
+++ b/pkgs/by-name/ku/kulala-fmt/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "kulala-fmt";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "mistweaverco";
+    repo = "kulala-fmt";
+    rev = "v${version}";
+    hash = "sha256-Fxxc8dJMiL7OVoovOt58vVaUloRjJX5hc8xSlzkwVc8=";
+  };
+
+  vendorHash = "sha256-uA29P6bcZNfxWsTfzsADBIqYgyfVX8dY8y70ZJKieas=";
+
+  CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/mistweaverco/kulala-fmt/cmd/kulalafmt.VERSION=${version}"
+  ];
+
+  meta = {
+    description = "Opinionated .http and .rest files linter and formatter";
+    homepage = "https://github.com/mistweaverco/kulala-fmt";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ CnTeng ];
+    mainProgram = "kulala-fmt";
+    platforms = lib.platforms.all;
+  };
+}
