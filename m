From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gofumpt: disable CGO, set ldflags, inject version
Date: Fri, 15 Dec 2023 15:46:49 +0000
Message-ID: <274492.patch.30fb02daf0ae@nixpkgs.nixlore.dev>
In-Reply-To: <274492@nixpkgs.nixlore.dev>
References: <274492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274492/commits/30fb02daf0aeff9ae6c8fa07ead7f7af9a331f47
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4016a8de10b33d08c37e5fd8e19dab4f717bc546)
---
 pkgs/development/tools/gofumpt/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/gofumpt/default.nix b/pkgs/development/tools/gofumpt/default.nix
index 2e1f95e24518..1a6e53afa025 100644
--- a/pkgs/development/tools/gofumpt/default.nix
+++ b/pkgs/development/tools/gofumpt/default.nix
@@ -13,6 +13,10 @@ buildGoModule rec {
 
   vendorHash = "sha256-W0WKEQgOIFloWsB4E1RTICVKVlj9ChGSpo92X+bjNEk=";
 
+  CGO_ENABLED = "0";
+
+  ldflags = "-s -w -X main.version=v${version}";
+
   checkFlags = [
     # Requires network access (Error: module lookup disabled by GOPROXY=off).
     "-skip=^TestScript/diagnose$"
