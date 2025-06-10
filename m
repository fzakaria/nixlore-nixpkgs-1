From: "Andreas Hindborg" <a.hindborg@kernel.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.cpupower: prepare for linux v6.16
Date: Tue, 10 Jun 2025 16:38:54 +0000
Message-ID: <415628.patch.597421ce87f0@nixpkgs.nixlore.dev>
In-Reply-To: <415628@nixpkgs.nixlore.dev>
References: <415628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415628/commits/597421ce87f0223226960e316b7e0bcfc7caabd6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cpupower in v6.16 is going to need an additional install flag, so add it.

(cherry picked from commit 1ebeaf890dfc9e09ab8181ab611007c7aaf11c8f)
---
 pkgs/os-specific/linux/cpupower/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/cpupower/default.nix b/pkgs/os-specific/linux/cpupower/default.nix
index c2e881b33c31..c80352a1e7e3 100644
--- a/pkgs/os-specific/linux/cpupower/default.nix
+++ b/pkgs/os-specific/linux/cpupower/default.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation {
     man = "share/man";
     include = "include";
     lib = "lib";
+    libexec = "libexec";
     locale = "share/locale";
     doc = "share/doc/cpupower";
     conf = "etc";
