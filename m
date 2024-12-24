From: "Darwin" <accfordarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] update
Date: Tue, 24 Dec 2024 20:07:22 +0000
Message-ID: <367993.patch.1cfcf4f97eb5@nixpkgs.nixlore.dev>
In-Reply-To: <367993@nixpkgs.nixlore.dev>
References: <367993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367993/commits/1cfcf4f97eb5b05b57fb8d5b7a2d41efdff51563
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reachable/package.nix | 29 ---------------------------
 1 file changed, 29 deletions(-)
 delete mode 100644 pkgs/by-name/re/reachable/package.nix

diff --git a/pkgs/by-name/re/reachable/package.nix b/pkgs/by-name/re/reachable/package.nix
deleted file mode 100644
index b751f8374b89..000000000000
--- a/pkgs/by-name/re/reachable/package.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildGoModule,
-}:
-buildGoModule rec {
-  pname = "reachable";
-  version = "0.1.0";
-  src = fetchFromGitHub {
-    owner = "italolelis";
-    repo = "reachable";
-    rev = version;
-    hash = "sha256-pEwqJidB+mRnic92K+y21h/ETuocTzlZNVVwCnmFeaA=";
-  };
-  vendorHash = "sha256-Imu8OWpywSszAmUD4FhR7lw2/zsgGl2QV8Edzob7RTA=";
-
-  ldflags = [
-    "-X cmd.version=${version}"
-  ];
-
-  meta = {
-    description = "Reachable is a CLI tool to check if a domain is up ";
-    homepage = "https://github.com/italolelis/reachable";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ darwincereska ];
-    mainProgram = "reachable";
-  };
-
-}
