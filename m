From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] boundary: init at 0.18.1
Date: Tue, 05 Nov 2024 02:34:21 +0000
Message-ID: <353748.patch.061e441f6c57@nixpkgs.nixlore.dev>
In-Reply-To: <353748@nixpkgs.nixlore.dev>
References: <353748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353748/commits/061e441f6c57c90973628a3a107e5f3afe0c00b4
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boundary/package.nix | 55 ++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/bo/boundary/package.nix

diff --git a/pkgs/by-name/bo/boundary/package.nix b/pkgs/by-name/bo/boundary/package.nix
new file mode 100644
index 000000000000..b52fba1cbbf4
--- /dev/null
+++ b/pkgs/by-name/bo/boundary/package.nix
@@ -0,0 +1,55 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+buildGoModule rec {
+  pname = "boundary";
+  version = "0.18.1";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "boundary";
+    rev = "v${version}";
+    hash = "sha256-BSGMF6Gea6KzzQi2xW/67ZkqMKfp44y5UZrF65eDePw=";
+  };
+
+  vendorHash = "sha256-+o33bXrgth2gFn0a9pQWjmDTfHAHk8mZVsgo+ahHkUw=";
+
+  subPackages = [ "cmd/boundary" ];
+
+  tags = [ "boundary" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/hashicorp/boundary/version.GitCommit=${src.rev}"
+    "-X github.com/hashicorp/boundary/version.Version=${version}"
+    "-X github.com/hashicorp/boundary/version.VersionPrerelease="
+    "-X github.com/hashicorp/boundary/version.BuildDate=1970-01-01T00:00:00Z"
+  ];
+
+  meta = with lib; {
+    homepage = "https://boundaryproject.io/";
+    changelog = "https://github.com/hashicorp/boundary/blob/v${version}/CHANGELOG.md";
+    description = "Enables identity-based access management for dynamic infrastructure";
+    longDescription = ''
+      Boundary provides a secure way to access hosts and critical systems
+      without having to manage credentials or expose your network, and is
+      entirely open source.
+
+      Boundary is designed to be straightforward to understand, highly scalable,
+      and resilient. It can run in clouds, on-prem, secure enclaves and more,
+      and does not require an agent to be installed on every end host.
+    '';
+    license = licenses.bsl11;
+    maintainers = with maintainers; [
+      jk
+      techknowlogick
+    ];
+    platforms = platforms.unix;
+    mainProgram = "boundary";
+  };
+}
