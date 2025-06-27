From: =?utf-8?q?Charlotte_=F0=9F=A6=9D_Dele=C5=84kec?= <lotte@chir.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] rocm-modules-6: throw on unsupported system
Date: Fri, 27 Jun 2025 06:18:04 +0000
Message-ID: <420442.patch.e2dda6ab1788@nixpkgs.nixlore.dev>
In-Reply-To: <420442@nixpkgs.nixlore.dev>
References: <420442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420442/commits/e2dda6ab17883c1fd702a8b41466a254e11921c9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/llvm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/rocm-modules/6/llvm/default.nix b/pkgs/development/rocm-modules/6/llvm/default.nix
index c4174805684c..cdb5d705b068 100644
--- a/pkgs/development/rocm-modules/6/llvm/default.nix
+++ b/pkgs/development/rocm-modules/6/llvm/default.nix
@@ -170,6 +170,7 @@ let
       "aarch64" = "AArch64";
     }
     .${llvmStdenv.targetPlatform.parsed.cpu.name}
+      or (throw "Unsupported CPU architecture: ${llvmStdenv.targetPlatform.parsed.cpu.name}")
   }";
   # -ffat-lto-objects = emit LTO object files that are compatible with non-LTO-supporting builds too
   # FatLTO objects are a special type of fat object file that contain LTO compatible IR in addition to generated object code,
