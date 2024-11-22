From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] zinit: fix manpage not found
Date: Fri, 22 Nov 2024 19:26:00 +0000
Message-ID: <358234.patch.9713c984c757@nixpkgs.nixlore.dev>
In-Reply-To: <358234@nixpkgs.nixlore.dev>
References: <358234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358234/commits/9713c984c757c27b43f3bc5b278c1c2a2618a10d
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zinit/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/zi/zinit/package.nix b/pkgs/by-name/zi/zinit/package.nix
index 8592b7cca946..bc3ad40d9b97 100644
--- a/pkgs/by-name/zi/zinit/package.nix
+++ b/pkgs/by-name/zi/zinit/package.nix
@@ -37,11 +37,19 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     installShellCompletion --zsh _zinit
 
     # Manpage
+    mkdir -p ${placeholder "man"}/share/man/man{1..9}
     installManPage doc/zinit.1
 
     runHook postInstall
   '';
 
+  postFixup = ''
+    substituteInPlace $out/share/zinit/zinit.zsh \
+      --replace-fail zinit.1 zinit.1.gz \
+      --replace-fail "\''${ZINIT[BIN_DIR]}/doc" ${placeholder "man"}/share/man/man1 \
+      --replace-fail "ZINIT[MAN_DIR]:=\''${ZPFX}/man" "ZINIT[MAN_DIR]:=${placeholder "man"}/share/man"
+  '';
+
   #TODO: output doc through zshelldoc
 
   meta = {
