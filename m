From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dut: init at 0-unstable-2024-07-31
Date: Sat, 19 Oct 2024 05:21:41 +0000
Message-ID: <326282.r2379220489@nixpkgs.nixlore.dev>
In-Reply-To: <326282@nixpkgs.nixlore.dev>
References: <326282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326282#pullrequestreview-2379220489
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

codeberg has a more adequate fetcher

My proposed patch
```patch
diff --git a/pkgs/by-name/du/dut/package.nix b/pkgs/by-name/du/dut/package.nix
index 731c7ae81fb3..9010aa1101ea 100644
--- a/pkgs/by-name/du/dut/package.nix
+++ b/pkgs/by-name/du/dut/package.nix
@@ -1,19 +1,19 @@
 {
   stdenv,
   lib,
-  fetchurl,
+  fetchFromGitea,
 }:

-let
-  rev = "041c6f26162c2286776fac246ddbda312da1563d";
-in
 stdenv.mkDerivation {
   pname = "dut";
   version = "0-unstable-2024-07-31";

-  src = fetchurl {
-    url = "https://codeberg.org/201984/dut/archive/${rev}.tar.gz";
-    sha256 = "sha256-4OAZfoftRNWXxm0vGlJOjNxUMvFzUKbfW0fYT2ne6Bk=";
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "201984";
+    repo = "dut";
+    rev = "041c6f26162c2286776fac246ddbda312da1563d";
+    hash = "sha256-YrBV5rG9rASI/5pwG3kcHoOvXBHhLJHvFFrvNhmGq2Y=";
   };

   installFlags = [
```
_How to apply (pick one):_

a. `curl -L "https://gist.github.com/pbsds/a7cfb4549c4e3a7334aae604d11cb874/raw" | git apply`
b. copy the patch above, run `git apply`, paste (typically `ctrl-shift-v`), press enter, then end the input with `ctrl-d`
