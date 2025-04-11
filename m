From: "Alexandru Tocar" <at@myquiet.place>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] creek: add `pkg-config` to `depsBuildBuild`
Date: Fri, 11 Apr 2025 21:48:02 +0000
Message-ID: <398022.patch.620e1ee213b7@nixpkgs.nixlore.dev>
In-Reply-To: <398022@nixpkgs.nixlore.dev>
References: <398022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398022/commits/620e1ee213b7dcfdb598ed6d7a1d3e7b316ac9e6
X-GitHub-Login: alexandrutocar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/creek/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cr/creek/package.nix b/pkgs/by-name/cr/creek/package.nix
index 0272a9458197..b15257704f3b 100644
--- a/pkgs/by-name/cr/creek/package.nix
+++ b/pkgs/by-name/cr/creek/package.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-3Q690DEMgPqURTHKzJwH5iVyTLvgYqNpxuwAEV+/Lyw=";
   };
 
+  depsBuildBuild = [ pkg-config ];
+
   nativeBuildInputs = [
     zig.hook
     pkg-config
