From: "paumr" <paum@bdisk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alot: refactoring - use substituteInPlace replace-fail
Date: Thu, 05 Sep 2024 16:31:07 +0000
Message-ID: <339844.patch.8822e6282299@nixpkgs.nixlore.dev>
In-Reply-To: <339844@nixpkgs.nixlore.dev>
References: <339844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339844/commits/8822e628229975726678875ebb88b5d9d825516b
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mailreaders/alot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/alot/default.nix b/pkgs/applications/networking/mailreaders/alot/default.nix
index 97fa3a8f8618..cf0de377e370 100644
--- a/pkgs/applications/networking/mailreaders/alot/default.nix
+++ b/pkgs/applications/networking/mailreaders/alot/default.nix
@@ -31,7 +31,7 @@ with python311.pkgs; buildPythonApplication rec {
 
   postPatch = ''
     substituteInPlace alot/settings/manager.py \
-      --replace /usr/share "$out/share"
+      --replace-fail /usr/share "$out/share"
   '';
 
   nativeBuildInputs = [
@@ -85,7 +85,7 @@ with python311.pkgs; buildPythonApplication rec {
       cp -r extra/themes $out/share/alot
 
       substituteInPlace extra/completion/alot-completion.zsh \
-        --replace "python3" "${completionPython.interpreter}"
+        --replace-fail "python3" "${completionPython.interpreter}"
       install -D extra/completion/alot-completion.zsh $out/share/zsh/site-functions/_alot
 
       sed "s,/usr/bin,$out/bin,g" extra/alot.desktop > $out/share/applications/alot.desktop
