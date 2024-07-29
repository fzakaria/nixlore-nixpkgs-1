From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nomad-driver-containerd: init at 0.9.4
Date: Mon, 29 Jul 2024 04:50:12 +0000
Message-ID: <330775.patch.af58c6c62102@nixpkgs.nixlore.dev>
In-Reply-To: <330775@nixpkgs.nixlore.dev>
References: <330775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330775/commits/af58c6c6210263a23a4f9d3bcae68f6263545fb4
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../no/nomad-driver-containerd/package.nix    | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/no/nomad-driver-containerd/package.nix

diff --git a/pkgs/by-name/no/nomad-driver-containerd/package.nix b/pkgs/by-name/no/nomad-driver-containerd/package.nix
new file mode 100644
index 000000000000..bf50bd1aeb62
--- /dev/null
+++ b/pkgs/by-name/no/nomad-driver-containerd/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchpatch,
+  containerd,
+}:
+
+buildGoModule rec {
+  pname = "nomad-driver-containerd";
+  version = "0.9.4";
+
+  src = fetchFromGitHub {
+    owner = "Roblox";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-11K1ACk2hhEi+sAlI932eKpyy82Md7j1edRWH2JJ8sI=";
+  };
+
+  # bump deps to fix CVE that isn't in a tagged release yet
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/Roblox/nomad-driver-containerd/commit/80b9be1353f701b9d47d874923a9e8ffed4dbd98.patch";
+      hash = "sha256-d4C/YwemmZQAt0fTAnQkJVKn8cK4kmxB+wQEHycdn9U=";
+    })
+    (fetchpatch {
+      url = "https://github.com/Roblox/nomad-driver-containerd/commit/cc0da224669a8f85a8b695288fe5ea748fb270c2.patch";
+      hash = "sha256-W8ZOKMkv1814cPNyqTaXUGhh44WfMizZNL4cNX+FOqg=";
+    })
+  ];
+
+  # replace version in file as it's defined using const, and thus cannot be overriden by ldflags
+  postPatch = ''
+    substituteInPlace containerd/driver.go --replace-warn 'PluginVersion = "v0.9.3"' 'PluginVersion = "v${version}"'
+  '';
+
+  CGO_ENABLED = "1";
+
+  vendorHash = "sha256-OO+a5AqhB0tf6lyodhYl9HUSaWvtXWwevRHYy1Q6VoU=";
+  subPackages = [ "." ];
+
+  buildInputs = [ containerd ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = with lib; {
+    homepage = "https://www.github.com/Roblox/nomad-driver-containerd";
+    description = "Containerd task driver for Nomad";
+    mainProgram = "nomad-driver-containerd";
+    platforms = platforms.linux;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ techknowlogick ];
+  };
+}
