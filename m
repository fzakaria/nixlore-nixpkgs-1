From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] visp: mark broken on x86_64-darwin
Date: Fri, 02 May 2025 11:58:07 +0000
Message-ID: <403603.patch.a1e717786933@nixpkgs.nixlore.dev>
In-Reply-To: <403603@nixpkgs.nixlore.dev>
References: <403603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403603/commits/a1e717786933b30d97374e67124a27c75c364521
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/visp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vi/visp/package.nix b/pkgs/by-name/vi/visp/package.nix
index 6323f8e7ebe4..59d150b95746 100644
--- a/pkgs/by-name/vi/visp/package.nix
+++ b/pkgs/by-name/vi/visp/package.nix
@@ -102,6 +102,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Open Source Visual Servoing Platform";
+    # ref. https://github.com/lagadic/visp/pull/1658
+    broken = stdenv.hostPlatform.system == "x86_64-darwin";
     homepage = "https://visp.inria.fr";
     changelog = "https://github.com/lagadic/visp/blob/v${finalAttrs.version}/ChangeLog.txt";
     license = lib.licenses.gpl2Plus;
