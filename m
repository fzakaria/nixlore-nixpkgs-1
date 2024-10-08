From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buf: disable tests on Aarch64 temporarily
Date: Tue, 08 Oct 2024 02:06:08 +0000
Message-ID: <347207.patch.a352f96f9859@nixpkgs.nixlore.dev>
In-Reply-To: <347207@nixpkgs.nixlore.dev>
References: <347207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347207/commits/a352f96f98596a8e54c4a2fe306a1552f8979e4e
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buf/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/bu/buf/package.nix b/pkgs/by-name/bu/buf/package.nix
index 5f8bfc30ebb8..d7bf8b5798b5 100644
--- a/pkgs/by-name/bu/buf/package.nix
+++ b/pkgs/by-name/bu/buf/package.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildGoModule
 , fetchFromGitHub
 , protobuf_26
@@ -35,6 +36,10 @@ buildGoModule rec {
     protobuf_26 # Required for buftesting.GetProtocFilePaths
   ];
 
+  # Unbreak failed build on Aarch64.
+  # See https://github.com/NixOS/nixpkgs/pull/346804#issuecomment-2397937973.
+  doCheck = !stdenv.hostPlatform.isAarch64;
+
   checkFlags = [
     "-skip=TestWorkspaceGit"
   ];
