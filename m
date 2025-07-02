From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/7]_hmcl:_add_comment_explaining_why_it=E2=80=99s_not_b?= =?utf-8?q?uilt_from_source?=
Date: Wed, 02 Jul 2025 12:30:21 +0000
Message-ID: <421777.patch.c147291ac446@nixpkgs.nixlore.dev>
In-Reply-To: <421777@nixpkgs.nixlore.dev>
References: <421777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421777/commits/c147291ac446f0f7857957553edd5a3802cf649b
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hm/hmcl/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
index 6aad2232f6d0..b1f640094d19 100644
--- a/pkgs/by-name/hm/hmcl/package.nix
+++ b/pkgs/by-name/hm/hmcl/package.nix
@@ -33,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "3.6.12";
 
   src = fetchurl {
+    # HMCL has built-in keys, such as the Microsoft OAuth secret and the CurseForge API key.
+    # See https://github.com/HMCL-dev/HMCL/blob/refs/tags/release-3.6.12/.github/workflows/gradle.yml#L26-L28
     url = "https://github.com/huanghongxun/HMCL/releases/download/release-${finalAttrs.version}/HMCL-${finalAttrs.version}.jar";
     hash = "sha256-ofrG7CVZIODJoHE6owR9P7viBlChamYF5PEpFeeOH4E=";
   };
