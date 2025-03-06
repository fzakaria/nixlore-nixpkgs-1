From: "Carl Calaquian" <camcalaquian@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ory-hydra: init at 2.3.0
Date: Thu, 06 Mar 2025 08:04:49 +0000
Message-ID: <387533.patch.b28f90a46d7a@nixpkgs.nixlore.dev>
In-Reply-To: <387533@nixpkgs.nixlore.dev>
References: <387533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387533/commits/b28f90a46d7a977149eab77d844846698ec9886f
X-GitHub-Login: camcalaquian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/ory-hydra/package.nix | 36 +++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/or/ory-hydra/package.nix

diff --git a/pkgs/by-name/or/ory-hydra/package.nix b/pkgs/by-name/or/ory-hydra/package.nix
new file mode 100644
index 000000000000..834274a031bb
--- /dev/null
+++ b/pkgs/by-name/or/ory-hydra/package.nix
@@ -0,0 +1,36 @@
+{
+  fetchFromGitHub,
+  buildGoModule,
+  lib,
+}:
+buildGoModule rec {
+  pname = "ory-hydra";
+  version = "2.3.0";
+  commit = "ee8c339ddada3a42529c0416897abc32bad03bbb";
+  src = fetchFromGitHub {
+    owner = "ory";
+    repo = "hydra";
+    rev = "v${version}";
+    hash = "sha256-f/pBRrFMfpcYSfejIGpCD5Kywtg5oyovw5RemvRDPTs=";
+  };
+
+  vendorHash = "sha256-g2NDPwLgM/LmndCgh5pXjc1DJ3pnGcHlWm+opPVK1bE=";
+
+  subPackages = [ "." ];
+
+  # Pass versioning information via ldflags
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/ory/hydra/v2/driver/config.Version=${version}"
+    "-X github.com/ory/hydra/v2/driver/config.Commit=${commit}"
+  ];
+
+  meta = {
+    description = "Open-source identity and access proxy that authorizes HTTP requests based on sets of rules";
+    homepage = "https://www.ory.sh/hydra/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ camcalaquian ];
+    mainProgram = "hydra";
+  };
+}
