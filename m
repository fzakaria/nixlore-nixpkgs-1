From: "PapayaJackal" <145766029+PapayaJackal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obfs4: 0.1.0 -> 0.4.0
Date: Sun, 20 Oct 2024 02:41:27 +0000
Message-ID: <349898.patch.9711acd3dc61@nixpkgs.nixlore.dev>
In-Reply-To: <349898@nixpkgs.nixlore.dev>
References: <349898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349898/commits/9711acd3dc611ba139f625a82bee58179d9aaae0
X-GitHub-Login: PapayaJackal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/obfs4/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/obfs4/default.nix b/pkgs/tools/networking/obfs4/default.nix
index b2317ef44c2f..a0b69e54c6d0 100644
--- a/pkgs/tools/networking/obfs4/default.nix
+++ b/pkgs/tools/networking/obfs4/default.nix
@@ -2,7 +2,7 @@
 
 buildGoModule rec {
   pname = "obfs4";
-  version = "0.1.0";
+  version = "0.4.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.torproject.org";
@@ -12,18 +12,20 @@ buildGoModule rec {
     # will collide with lyrebird Gtk3 program.
     repo = "lyrebird";
     rev = "lyrebird-${version}";
-    hash = "sha256-2qBSmAsaR3hfxuoR5U5UAFQAepUOEUnIGoxc/GZ5LmY=";
+    hash = "sha256-aPALWvngC/BVQO73yUAykHvEb6T0DZcGMowXINDqhpQ=";
   };
 
-  vendorHash = "sha256-O8CsvpwL9cfipl4M0BquSnG9tBrt/+i+i80OYk2mNiI=";
+  vendorHash = "sha256-iR3+ZMEF0SB3EoLTf2gtqTe3CQcjtDRhfwwbwGj3pXo=";
 
   ldflags = [ "-s" "-w" ];
 
+  subPackages = [ "cmd/lyrebird" ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = ''
-    installManPage doc/obfs4proxy.1
-    ln -s $out/share/man/man1/{obfs4proxy,lyrebird}.1
+    installManPage doc/lyrebird.1
+    ln -s $out/share/man/man1/{lyrebird,obfs4proxy}.1
   '';
 
   meta = with lib; {
