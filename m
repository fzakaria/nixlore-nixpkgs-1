From: "Darwin" <accfordarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] update
Date: Wed, 25 Dec 2024 14:49:51 +0000
Message-ID: <368136.patch.daf17bffa0a2@nixpkgs.nixlore.dev>
In-Reply-To: <368136@nixpkgs.nixlore.dev>
References: <368136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368136/commits/daf17bffa0a23ed9b099dff84555fe0a21ad10c0
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncp/package.nix | 24 ------------------------
 1 file changed, 24 deletions(-)
 delete mode 100644 pkgs/by-name/nc/ncp/package.nix

diff --git a/pkgs/by-name/nc/ncp/package.nix b/pkgs/by-name/nc/ncp/package.nix
deleted file mode 100644
index 71081ab40173..000000000000
--- a/pkgs/by-name/nc/ncp/package.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildGoModule,
-}:
-buildGoModule rec {
-  pname = "ncp";
-  version = "0.1.5";
-  src = fetchFromGitHub {
-    owner = "kha7iq";
-    repo = "ncp";
-    rev = "v${version}";
-    hash = "sha256-3YqY7FtpwYHgZuroICrtI8tvTZCiU2xlWOFCGRgbmPo=";
-  };
-  vendorHash = "sha256-Q6nYI9u5Jl7rxv8b8tLVTLhbJw5GSe/Sl+QOK285E8I=";
-
-  meta = {
-    description = "Effortlessly transfer files and folders, to and from your NFS server.";
-    homepage = "https://github.com/kha7iq/ncp";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ darwincereska ];
-    mainProgram = "ncp";
-  };
-}
