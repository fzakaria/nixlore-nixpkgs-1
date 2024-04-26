From: "Yingchi Long" <i@lyc.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fixup tokenizer
Date: Fri, 26 Apr 2024 12:02:31 +0000
Message-ID: <306957.patch.2a05edc908a2@nixpkgs.nixlore.dev>
In-Reply-To: <306957@nixpkgs.nixlore.dev>
References: <306957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306957/commits/2a05edc908a2a367280fed1ed183e517a6022da8
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/nix-gitignore/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/nix-gitignore/default.nix b/pkgs/build-support/nix-gitignore/default.nix
index 02590a6fef9e..c10d1d78587a 100644
--- a/pkgs/build-support/nix-gitignore/default.nix
+++ b/pkgs/build-support/nix-gitignore/default.nix
@@ -68,7 +68,7 @@ in rec {
           escs = "\\*?";
           splitString =
             let recurse = str : [(substring 0 1 str)] ++
-                                 (optionals (str != "") (recurse (substring 1 (stringLengthstr) str) ));
+                                 (optionals (str != "") (recurse (substring 1 (stringLength str) str) ));
             in str : recurse str;
           chars = s: filter (c: c != "" && !isList c) (splitString s);
           escape = s: map (c: "\\" + c) (chars s);
