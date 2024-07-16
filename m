From: "oldshensheep" <oldshensheep@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpftop: disable zerocallusedregs hardening
Date: Tue, 16 Jul 2024 09:45:01 +0000
Message-ID: <327611.patch.85f3bd8e59d7@nixpkgs.nixlore.dev>
In-Reply-To: <327611@nixpkgs.nixlore.dev>
References: <327611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327611/commits/85f3bd8e59d733891da2b2dec8a25ec05fc9283c
X-GitHub-Login: oldshensheep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bp/bpftop/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/bp/bpftop/package.nix b/pkgs/by-name/bp/bpftop/package.nix
index a60c26c3e967..d30ceb62d764 100644
--- a/pkgs/by-name/bp/bpftop/package.nix
+++ b/pkgs/by-name/bp/bpftop/package.nix
@@ -31,6 +31,10 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } {
 
   nativeBuildInputs = [ pkg-config ];
 
+  hardeningDisable = [
+    "zerocallusedregs"
+  ];
+
   meta = {
     description = "Dynamic real-time view of running eBPF programs";
     homepage = "https://github.com/Netflix/bpftop";
