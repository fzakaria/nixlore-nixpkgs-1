From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nvidia-container-toolkit: set gitCommit version variable
Date: Sat, 10 May 2025 15:21:17 +0000
Message-ID: <405919.patch.0475750bfaa3@nixpkgs.nixlore.dev>
In-Reply-To: <405919@nixpkgs.nixlore.dev>
References: <405919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405919/commits/0475750bfaa3f89f2563e81991aba6c4029916bd
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/nv/nvidia-container-toolkit/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
index c4f24974c53e..5d3bfa962b42 100644
--- a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
+++ b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
@@ -80,6 +80,8 @@ buildGoModule rec {
     # "-X name=value"
     "-X"
     "${cliVersionPackage}.version=${version}"
+    "-X"
+    "github.com/NVIDIA/nvidia-container-toolkit/internal/info.gitCommit=${src.rev}"
   ];
 
   nativeBuildInputs = [
