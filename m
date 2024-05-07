From: "Michael Bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] fix vfork on rv32
Date: Tue, 07 May 2024 17:20:26 +0000
Message-ID: <309896.patch.b4ecec64983a@nixpkgs.nixlore.dev>
In-Reply-To: <309896@nixpkgs.nixlore.dev>
References: <309896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309896/commits/b4ecec64983a67c0de5336d727b200281de9c227
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/musl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
index 4ee2d1881e3e..6d0474dfe44e 100644
--- a/pkgs/os-specific/linux/musl/default.nix
+++ b/pkgs/os-specific/linux/musl/default.nix
@@ -63,6 +63,8 @@ stdenv.mkDerivation rec {
     substituteInPlace configure \
       --replace -fno-unwind-tables "" \
       --replace -fno-asynchronous-unwind-tables ""
+    mkdir -pv src/process/riscv32/
+    cp -v src/process/riscv{64,32}/vfork.s
   '';
 
   patches = [
