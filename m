From: "am-on" <am-on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Fail if patching lib paths fails
Date: Wed, 21 May 2025 15:26:14 +0000
Message-ID: <409458.patch.cd1c676f96d9@nixpkgs.nixlore.dev>
In-Reply-To: <409458@nixpkgs.nixlore.dev>
References: <409458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409458/commits/cd1c676f96d943bb711ee71f3d41ed06ed287c04
X-GitHub-Login: am-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wordfence-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wo/wordfence-cli/package.nix b/pkgs/by-name/wo/wordfence-cli/package.nix
index 4f58e49efab7..872f86844f6f 100644
--- a/pkgs/by-name/wo/wordfence-cli/package.nix
+++ b/pkgs/by-name/wo/wordfence-cli/package.nix
@@ -42,8 +42,8 @@ let
 
     postPatch = ''
       substituteInPlace wordfence/util/library.py \
-        --replace '@PCRE_OUT@' "${pcre.out}" \
-        --replace '@HS_OUT@'  "${hyperscan.out}"
+        --replace-fail '@PCRE_OUT@' "${pcre.out}" \
+        --replace-fail '@HS_OUT@'  "${hyperscan.out}"
     '';
 
     doCheck = false;
