From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ceph: fix build
Date: Sat, 31 Aug 2024 13:55:12 +0000
Message-ID: <338630.patch.500262409138@nixpkgs.nixlore.dev>
In-Reply-To: <338630@nixpkgs.nixlore.dev>
References: <338630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338630/commits/500262409138d999343f6c2e496e35646359f278
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure: https://hydra.nixos.org/build/265092568/nixlog/2/tail
(cherry picked from commit c4cdd4aaa38c169eb1e7d3cdb5e7234841e66b28)
---
 pkgs/tools/filesystems/ceph/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index fd0529d46f31..ab96126b1013 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -318,6 +318,11 @@ in rec {
     pname = "ceph";
     inherit src version;
 
+    postPatch = ''
+      substituteInPlace cmake/modules/Finduring.cmake \
+        --replace-fail "liburing.a liburing" "uring"
+    '';
+
     nativeBuildInputs = [
       cmake
       fmt
