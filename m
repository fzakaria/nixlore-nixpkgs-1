From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] callPackage: Add comment about callPackage/mkPackage usage
Date: Sun, 17 Mar 2024 21:58:29 +0000
Message-ID: <296769.patch.3ca396c6aee0@nixpkgs.nixlore.dev>
In-Reply-To: <296769@nixpkgs.nixlore.dev>
References: <296769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296769/commits/3ca396c6aee0d30d028a8d726944b6acab51b38b
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 679a91d8e400..d1d987d3dcf9 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -303,6 +303,10 @@ rec {
     if missingArgs == { } then
       if fargs ? mkPackage then
         if fargs != { mkPackage = false; } then
+          # If your file is e.g. an attrset with a package and something else,
+          # use `{ callPackage }: { foo = callPackage ({ mkPackage}: ...); ... }`
+          # Explaining that in the error message would be too verbose and confusing.
+          # TODO: link to docs
           throw ''
             callPackage: A package function that uses `mkPackage` must only have `{ mkPackage }:` as its arguments.
             Any other dependencies should be taken from the `mkPackage` callback.
