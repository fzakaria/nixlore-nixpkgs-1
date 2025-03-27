From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] golangci-lint-langserver: temporarily disable tests
Date: Thu, 27 Mar 2025 06:46:33 +0000
Message-ID: <393626.patch.a328fc31ba2c@nixpkgs.nixlore.dev>
In-Reply-To: <393626@nixpkgs.nixlore.dev>
References: <393626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393626/commits/a328fc31ba2c3bbf777e40eba10a1d035ca2cff9
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/golangci-lint-langserver/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/go/golangci-lint-langserver/package.nix b/pkgs/by-name/go/golangci-lint-langserver/package.nix
index 6e9c47172656..b6695d6ae77e 100644
--- a/pkgs/by-name/go/golangci-lint-langserver/package.nix
+++ b/pkgs/by-name/go/golangci-lint-langserver/package.nix
@@ -21,6 +21,9 @@ buildGoModule rec {
 
   subPackages = [ "." ];
 
+  # renable after https://github.com/nametake/golangci-lint-langserver/pull/52
+  doCheck = false;
+
   nativeCheckInputs = [
     golangci-lint
     writableTmpDirAsHomeHook
