From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prl-tools: install prlbinfmtconfig
Date: Wed, 14 Aug 2024 16:35:16 +0000
Message-ID: <334661.patch.ba90dc704a16@nixpkgs.nixlore.dev>
In-Reply-To: <334661@nixpkgs.nixlore.dev>
References: <334661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334661/commits/ba90dc704a16dbb4ad58075fdbae269f80e25e1c
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/prl-tools/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/prl-tools/default.nix b/pkgs/os-specific/linux/prl-tools/default.nix
index 664e499cd1d4..9b2d6778f925 100644
--- a/pkgs/os-specific/linux/prl-tools/default.nix
+++ b/pkgs/os-specific/linux/prl-tools/default.nix
@@ -142,6 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
       done
 
       install -Dm755 ../../tools/prlfsmountd.sh $out/sbin/prlfsmountd
+      install -Dm755 ../../tools/prlbinfmtconfig.sh $out/sbin/prlbinfmtconfig
       for f in $out/bin/* $out/sbin/*; do
         wrapProgram $f \
           --prefix LD_LIBRARY_PATH ':' "${libPath}" \
