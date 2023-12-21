From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] julia.withPackages: let environment inherit meta from julia
Date: Thu, 21 Dec 2023 23:04:15 +0000
Message-ID: <275911.patch.42e7a23280c4@nixpkgs.nixlore.dev>
In-Reply-To: <275911@nixpkgs.nixlore.dev>
References: <275911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275911/commits/42e7a23280c4d73a1d2541786bf181c3661fffcf
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/julia-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/julia-modules/default.nix b/pkgs/development/julia-modules/default.nix
index 973a50abe30d..f2c90752f098 100644
--- a/pkgs/development/julia-modules/default.nix
+++ b/pkgs/development/julia-modules/default.nix
@@ -170,6 +170,7 @@ runCommand "julia-${julia.version}-env" {
 
   inherit julia;
   inherit juliaWrapped;
+  meta = julia.meta;
 
   # Expose the steps we used along the way in case the user wants to use them, for example to build
   # expressions and build them separately to avoid IFD.
