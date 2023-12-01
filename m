From: "annalee" <150648636+a-n-n-a-l-e-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/README.md: base32 hash -> SRI formatted hash encoded with base64
Date: Fri, 01 Dec 2023 16:24:27 +0000
Message-ID: <271477.patch.9c929210d1dc@nixpkgs.nixlore.dev>
In-Reply-To: <271477@nixpkgs.nixlore.dev>
References: <271477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271477/commits/9c929210d1dc0e3c5325a56055934cf6a1a868b8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

testing: copy pasted `nix-hash --type sha256 --to-sri HASH` replaced
hash with a sha256 hash and verified correct sri formated hash
generated.

verified `nix-prefetch-github` returns sri formated hashes encoded with
base64.
---
 pkgs/README.md | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/README.md b/pkgs/README.md
index 31a590e43d8d..13e8bf2f9499 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -451,15 +451,15 @@ Preferred source hash type is sha256. There are several ways to get it.
 
 3. Upstream provided hash: use it when upstream provides `sha256` or `sha512` (when upstream provides `md5`, don't use it, compute `sha256` instead).
 
-    A little nuance is that `nix-prefetch-*` tools produce hash encoded with `base32`, but upstream usually provides hexadecimal (`base16`) encoding. Fetchers understand both formats. Nixpkgs does not standardize on any one format.
+    A little nuance is that `nix-prefetch-*` tools produce an SRI formated hash encoded with `base64`, but upstream usually provides hexadecimal (`base16`) encoding. Fetchers understand both formats. Nixpkgs does not standardize on any one format.
 
     You can convert between formats with nix-hash, for example:
 
     ```ShellSession
-    $ nix-hash --type sha256 --to-base32 HASH
+    $ nix-hash --type sha256 --to-sri HASH
     ```
 
-4. Extracting hash from local source tarball can be done with `sha256sum`. Use `nix-prefetch-url file:///path/to/tarball` if you want base32 hash.
+4. Extracting hash from local source tarball can be done with `sha256sum`. Use `nix-prefetch-url file:///path/to/tarball` if you want an SRI hash with base64 encoding.
 
 5. Fake hash: set the hash to one of
 
