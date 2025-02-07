From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] nixos-rebuild-ng: enable c3 lints
Date: Fri, 07 Feb 2025 02:03:19 +0000
Message-ID: <379975.patch.254d7f7cf0bb@nixpkgs.nixlore.dev>
In-Reply-To: <379975@nixpkgs.nixlore.dev>
References: <379975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379975/commits/254d7f7cf0bbc57f77a304b7fef41d7616ce975d
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jörg Thalheim <joerg@thalheim.io>
---
 pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml b/pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml
index 863830562e6f..459f7d63efc7 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml
@@ -41,6 +41,8 @@ ignore_missing_imports = true
 extend-select = [
     # don't shadow built-in names
     "A",
+    # Better list/set/dict comprehensions
+    "C4",
     # ensure imports are sorted
     "I",
     # Automatically upgrade syntax for newer versions
