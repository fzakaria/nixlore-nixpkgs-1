From: "Mathew Polzin" <matt.polzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] protoc-gen-elixir: add update script
Date: Mon, 24 Mar 2025 03:52:18 +0000
Message-ID: <392617.patch.0a712020b49e@nixpkgs.nixlore.dev>
In-Reply-To: <392617@nixpkgs.nixlore.dev>
References: <392617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392617/commits/0a712020b49eb4ac5bc8998f7228b9e4f55ed69f
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protoc-gen-elixir/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pr/protoc-gen-elixir/package.nix b/pkgs/by-name/pr/protoc-gen-elixir/package.nix
index e82bb39a2a1f..8e62c516bf7d 100644
--- a/pkgs/by-name/pr/protoc-gen-elixir/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-elixir/package.nix
@@ -2,6 +2,7 @@
   beamPackages,
   fetchFromGitHub,
   lib,
+  nix-update-script,
 }:
 beamPackages.mixRelease rec {
   pname = "protoc-gen-elixir";
@@ -34,6 +35,8 @@ beamPackages.mixRelease rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "A protoc plugin to generate Elixir code";
     mainProgram = "protoc-gen-elixir";
