From: "Mandy Schoep" <2277717+OhMyMndy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] longhornctl: init at 1.7.2
Date: Thu, 21 Nov 2024 16:52:38 +0000
Message-ID: <357935.patch.02cf52264c19@nixpkgs.nixlore.dev>
In-Reply-To: <357935@nixpkgs.nixlore.dev>
References: <357935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357935/commits/02cf52264c19b1634526a3679093068066a38f16
X-GitHub-Login: OhMyMndy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         |  6 ++++
 pkgs/by-name/lo/longhornctl/package.nix | 43 +++++++++++++++++++++++++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/lo/longhornctl/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e4ce300f7cda..4e7aed875961 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16267,6 +16267,12 @@
     githubId = 49906709;
     name = "Dakota";
   };
+  ohmymndy = {
+    email = "mandyschoep@gmail.com";
+    github = "OhMyMndy";
+    githubId = 227771;
+    name = "Mandy Schoep";
+  };
   oida = {
     email = "oida@posteo.de";
     github = "oida";
diff --git a/pkgs/by-name/lo/longhornctl/package.nix b/pkgs/by-name/lo/longhornctl/package.nix
new file mode 100644
index 000000000000..f5344b7be5d2
--- /dev/null
+++ b/pkgs/by-name/lo/longhornctl/package.nix
@@ -0,0 +1,43 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, nixosTests
+,
+}:
+buildGoModule rec {
+  pname = "longhornctl";
+  version = "1.7.2";
+
+  src = fetchFromGitHub {
+    owner = "longhorn";
+    repo = "cli";
+    rev = "v${version}";
+    hash = "sha256-G0GJUtskJ99M5hCY5Ao+rbM8CAGMSOqbuDRhWSPJs8k=";
+  };
+
+  vendorHash = null;
+
+  subPackages = [ "cmd/remote" ];
+
+  ldflags = [
+    "-X github.com/longhorn/cli/meta.Version=${version}"
+    "-X github.com/longhorn/cli/meta.BuildDate=1970-01-01T00:00:00Z"
+  ];
+
+  postInstall = ''
+    ln -s $out/bin/remote $out/bin/longhornctl
+  '';
+
+  passthru.tests = { inherit (nixosTests) longhornctl; };
+
+  meta = {
+    description = "a CLI (command-line interface) designed to simplify Longhorn manual operations.";
+    downloadPage = "https://github.com/longhorn/cli";
+    homepage = "https://longhorn.io/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      ohmymndy
+    ];
+    mainProgram = "longhornctl";
+  };
+}
