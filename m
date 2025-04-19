From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: add loongarch64 cpu support
Date: Sat, 19 Apr 2025 08:06:27 +0000
Message-ID: <399995.patch.4720a507e97a@nixpkgs.nixlore.dev>
In-Reply-To: <399995@nixpkgs.nixlore.dev>
References: <399995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399995/commits/4720a507e97a8f042861e582cc43cb32f77b493b
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.23.nix   | 1 +
 pkgs/development/compilers/go/1.24.nix   | 1 +
 pkgs/development/compilers/go/binary.nix | 1 +
 3 files changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/go/1.23.nix b/pkgs/development/compilers/go/1.23.nix
index 75109597048f..9fb366bf4f42 100644
--- a/pkgs/development/compilers/go/1.23.nix
+++ b/pkgs/development/compilers/go/1.23.nix
@@ -28,6 +28,7 @@ let
       "armv6l" = "arm";
       "armv7l" = "arm";
       "i686" = "386";
+      "loongarch64" = "loong64";
       "mips" = "mips";
       "mips64el" = "mips64le";
       "mipsel" = "mipsle";
diff --git a/pkgs/development/compilers/go/1.24.nix b/pkgs/development/compilers/go/1.24.nix
index f952054a5f6f..97f4fc14851d 100644
--- a/pkgs/development/compilers/go/1.24.nix
+++ b/pkgs/development/compilers/go/1.24.nix
@@ -28,6 +28,7 @@ let
       "armv6l" = "arm";
       "armv7l" = "arm";
       "i686" = "386";
+      "loongarch64" = "loong64";
       "mips" = "mips";
       "mips64el" = "mips64le";
       "mipsel" = "mipsle";
diff --git a/pkgs/development/compilers/go/binary.nix b/pkgs/development/compilers/go/binary.nix
index aa993542249f..7fd361f5e4f8 100644
--- a/pkgs/development/compilers/go/binary.nix
+++ b/pkgs/development/compilers/go/binary.nix
@@ -18,6 +18,7 @@ let
       "armv7l" = "armv6l";
       "powerpc64le" = "ppc64le";
       "riscv64" = "riscv64";
+      "loongarch64" = "loong64";
     }
     .${platform.parsed.cpu.name} or (throw "Unsupported CPU ${platform.parsed.cpu.name}");
 
