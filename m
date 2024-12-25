From: "Darwin" <accfordarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] ncp: init 0.1.5
Date: Wed, 25 Dec 2024 03:06:05 +0000
Message-ID: <368056.patch.36f62c10b6dd@nixpkgs.nixlore.dev>
In-Reply-To: <368056@nixpkgs.nixlore.dev>
References: <368056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368056/commits/36f62c10b6dd6f4c93b8712496f4156706473145
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncp/package.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/nc/ncp/package.nix

diff --git a/pkgs/by-name/nc/ncp/package.nix b/pkgs/by-name/nc/ncp/package.nix
new file mode 100644
index 000000000000..71081ab40173
--- /dev/null
+++ b/pkgs/by-name/nc/ncp/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+buildGoModule rec {
+  pname = "ncp";
+  version = "0.1.5";
+  src = fetchFromGitHub {
+    owner = "kha7iq";
+    repo = "ncp";
+    rev = "v${version}";
+    hash = "sha256-3YqY7FtpwYHgZuroICrtI8tvTZCiU2xlWOFCGRgbmPo=";
+  };
+  vendorHash = "sha256-Q6nYI9u5Jl7rxv8b8tLVTLhbJw5GSe/Sl+QOK285E8I=";
+
+  meta = {
+    description = "Effortlessly transfer files and folders, to and from your NFS server.";
+    homepage = "https://github.com/kha7iq/ncp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ darwincereska ];
+    mainProgram = "ncp";
+  };
+}
