From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hal-hardware-analyzer: fix gcc-14 build
Date: Thu, 26 Dec 2024 21:29:15 +0000
Message-ID: <368417.patch.f3e154aa734c@nixpkgs.nixlore.dev>
In-Reply-To: <368417@nixpkgs.nixlore.dev>
References: <368417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368417/commits/f3e154aa734cfd0e2a8d12a4fc3d929abe94def2
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add missing include <algorithm>
`https://github.com/emsec/hal/issues/602`
---
 .../science/electronics/hal-hardware-analyzer/default.nix       | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix b/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix
index 9d1c447c9c84..1f42d5ae2a62 100644
--- a/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix
+++ b/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix
@@ -55,6 +55,8 @@ stdenv.mkDerivation rec {
     shopt -s extglob
     rm -rf deps/!(abc|sanitizers-cmake|subprocess)/*
     shopt -u extglob
+    # https://github.com/emsec/hal/issues/602
+    sed -i 1i'#include <algorithm>' include/hal_core/utilities/utils.h
   '';
 
   nativeBuildInputs = [
