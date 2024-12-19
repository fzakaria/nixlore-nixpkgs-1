From: "Abin Simon" <mail@meain.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oapi-codegen: match version string with upstream
Date: Thu, 19 Dec 2024 07:04:37 +0000
Message-ID: <366440.patch.fc690bcfc993@nixpkgs.nixlore.dev>
In-Reply-To: <366440@nixpkgs.nixlore.dev>
References: <366440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366440/commits/fc690bcfc993e28a4a16e2e1aa4ec258d0e6e676
X-GitHub-Login: meain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream version strings have a `v` prefix and if we avoid it in the
nix build we might run into mismatch if the CI is using a non nix
version of oapi-codegen.

This is a problems as folks might have CI checks which would check for
diffs in the generated files to ensure that the code was regenerated.

Ref: https://github.com/oapi-codegen/oapi-codegen/blob/9feb3033b6127185b7d89e240bcf5471bf8328f4/examples/no-vcs-version-override/README.md?plain=1#L13
---
 pkgs/by-name/oa/oapi-codegen/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/oa/oapi-codegen/package.nix b/pkgs/by-name/oa/oapi-codegen/package.nix
index 42acac59aef8..9bc65d7c55ec 100644
--- a/pkgs/by-name/oa/oapi-codegen/package.nix
+++ b/pkgs/by-name/oa/oapi-codegen/package.nix
@@ -22,7 +22,7 @@ buildGoModule rec {
 
   subPackages = [ "cmd/oapi-codegen" ];
 
-  ldflags = [ "-X main.noVCSVersionOverride=${version}" ];
+  ldflags = [ "-X main.noVCSVersionOverride=v${version}" ];
 
   meta = with lib; {
     description = "Go client and server OpenAPI 3 generator";
