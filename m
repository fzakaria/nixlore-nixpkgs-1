From: "wackbyte" <wackbyte@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lune: ignore `.cargo/config.toml`
Date: Sun, 14 Jan 2024 21:30:06 +0000
Message-ID: <281019.patch.1caeb1e80b92@nixpkgs.nixlore.dev>
In-Reply-To: <281019@nixpkgs.nixlore.dev>
References: <281019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281019/commits/1caeb1e80b92eab10933ff070e833e126cbc2f06
X-GitHub-Login: wackbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/lune/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/interpreters/lune/default.nix b/pkgs/development/interpreters/lune/default.nix
index 9899fb4e42fe..42d7edfb5deb 100644
--- a/pkgs/development/interpreters/lune/default.nix
+++ b/pkgs/development/interpreters/lune/default.nix
@@ -32,6 +32,11 @@ rustPlatform.buildRustPackage rec {
     SystemConfiguration
   ];
 
+  # error: linker `aarch64-linux-gnu-gcc` not found
+  postPatch = ''
+    rm .cargo/config.toml
+  '';
+
   checkFlags = [
     # require internet access
     "--skip=tests::net_request_codes"
