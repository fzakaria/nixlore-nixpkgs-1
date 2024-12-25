From: "Darwin" <accfordarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] update
Date: Wed, 25 Dec 2024 14:49:50 +0000
Message-ID: <368136.patch.da0c6483c20c@nixpkgs.nixlore.dev>
In-Reply-To: <368136@nixpkgs.nixlore.dev>
References: <368136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368136/commits/da0c6483c20c31df5a21a7e5875ea7ef43a736d1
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
