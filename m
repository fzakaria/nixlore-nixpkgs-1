From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] parca-agent: add `nix-update-script`
Date: Tue, 27 May 2025 10:42:21 +0000
Message-ID: <411361.patch.b937812e0100@nixpkgs.nixlore.dev>
In-Reply-To: <411361@nixpkgs.nixlore.dev>
References: <411361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411361/commits/b937812e01001dc4d458d852e23b503de28178e9
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parca-agent/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pa/parca-agent/package.nix b/pkgs/by-name/pa/parca-agent/package.nix
index ba47b0ea01e3..9f8fb55e8655 100644
--- a/pkgs/by-name/pa/parca-agent/package.nix
+++ b/pkgs/by-name/pa/parca-agent/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   lib,
   stdenv,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -35,6 +36,8 @@ buildGoModule rec {
     "netgo"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "eBPF based, always-on profiling agent";
     homepage = "https://github.com/parca-dev/parca-agent";
