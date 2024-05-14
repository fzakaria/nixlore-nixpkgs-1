From: "Dominique Martinet" <asmadeus@codewreck.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bcc/bpftrace: add missing platforms=linux
Date: Tue, 14 May 2024 05:43:09 +0000
Message-ID: <311566.patch.c87348b2c154@nixpkgs.nixlore.dev>
In-Reply-To: <311566@nixpkgs.nixlore.dev>
References: <311566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311566/commits/c87348b2c154df46c16f81630bd61990bb8b1885
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bcc and bpftrace depend on bpf which is linux-specific
---
 pkgs/by-name/bc/bcc/package.nix      | 1 +
 pkgs/by-name/bp/bpftrace/package.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/by-name/bc/bcc/package.nix b/pkgs/by-name/bc/bcc/package.nix
index 3cf9b26f4fdd..ae8ab4fcaccb 100644
--- a/pkgs/by-name/bc/bcc/package.nix
+++ b/pkgs/by-name/bc/bcc/package.nix
@@ -118,5 +118,6 @@ python3.pkgs.buildPythonApplication rec {
     homepage    = "https://iovisor.github.io/bcc/";
     license     = licenses.asl20;
     maintainers = with maintainers; [ ragge mic92 thoughtpolice martinetd ];
+    platforms   = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/bp/bpftrace/package.nix b/pkgs/by-name/bp/bpftrace/package.nix
index 068f4532451b..dff13ecab56a 100644
--- a/pkgs/by-name/bp/bpftrace/package.nix
+++ b/pkgs/by-name/bp/bpftrace/package.nix
@@ -67,5 +67,6 @@ stdenv.mkDerivation rec {
     mainProgram = "bpftrace";
     license     = licenses.asl20;
     maintainers = with maintainers; [ rvl thoughtpolice martinetd mfrw ];
+    platforms   = platforms.linux;
   };
 }
