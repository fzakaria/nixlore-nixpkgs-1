From: "oluceps" <secinia@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phantun: init at 0.7.0-unstable-2025-02-23
Date: Sun, 23 Feb 2025 07:39:02 +0000
Message-ID: <384449.patch.27117026165b@nixpkgs.nixlore.dev>
In-Reply-To: <384449@nixpkgs.nixlore.dev>
References: <384449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384449/commits/27117026165ba93327e337d28a0879ac33372948
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phantun/package.nix | 30 +++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ph/phantun/package.nix

diff --git a/pkgs/by-name/ph/phantun/package.nix b/pkgs/by-name/ph/phantun/package.nix
new file mode 100644
index 000000000000..0a92cbc9ea96
--- /dev/null
+++ b/pkgs/by-name/ph/phantun/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "phantun";
+  version = "0.7.0-unstable-2025-02-23";
+
+  src = fetchFromGitHub {
+    owner = "dndx";
+    repo = "phantun";
+    rev = "14f831c02b396c757f44a016edae2f4124f52035";
+    hash = "sha256-dYj+X57+jwqOkog6qC0FrDqFd2VrbaJci2HiAVfn8+c=";
+  };
+
+  cargoHash = "sha256-l5VoSJNuoGQ/NPZfRIB1KYJ5dkIUXH890EAcM8DZqa0=";
+  useFetchCargoVendor = true;
+
+  meta = {
+    description = "Transforms UDP stream into (fake) TCP streams that can go through Layer 3 & Layer 4 (NAPT) firewalls/NATs";
+    homepage = "https://github.com/dndx/phantun";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ oluceps ];
+  };
+}
