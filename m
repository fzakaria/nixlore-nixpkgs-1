From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] sipvicious: alias kali linux binary names
Date: Tue, 16 Jul 2024 05:08:14 +0000
Message-ID: <327560.patch.a9ed10908c7d@nixpkgs.nixlore.dev>
In-Reply-To: <327560@nixpkgs.nixlore.dev>
References: <327560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327560/commits/a9ed10908c7d2f2dd3a49599ec28e94b01c21ee4
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/sipvicious/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/security/sipvicious/default.nix b/pkgs/tools/security/sipvicious/default.nix
index 8b0fa05cf0b5..ecef8c68bf80 100644
--- a/pkgs/tools/security/sipvicious/default.nix
+++ b/pkgs/tools/security/sipvicious/default.nix
@@ -28,6 +28,12 @@ python3.pkgs.buildPythonApplication rec {
 
   postInstall = ''
     installManPage man1/*.1
+
+    # Alias kali linux's binary names
+    # https://salsa.debian.org/debian/sipvicious/-/blob/9f821cd91e5519d5d19e9cdc0272eeb95ddcccf5/debian/sipvicious.links
+    for p in svcrack svcrash svmap svreport svwar; do
+      ln -s "$out/bin/sipvicious_$p" "$out/bin/$p"
+    done
   '';
 
   # Project has no tests
