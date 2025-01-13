From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gitui: add `passthru.updateScript`
Date: Mon, 13 Jan 2025 23:17:03 +0000
Message-ID: <373583.patch.39e879321802@nixpkgs.nixlore.dev>
In-Reply-To: <373583@nixpkgs.nixlore.dev>
References: <373583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373583/commits/39e8793218022311944d633b5eb5aa83783b886f
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitui/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gi/gitui/package.nix b/pkgs/by-name/gi/gitui/package.nix
index 7b1111bdec6b..3e6dd54dbe52 100644
--- a/pkgs/by-name/gi/gitui/package.nix
+++ b/pkgs/by-name/gi/gitui/package.nix
@@ -8,6 +8,7 @@
   pkg-config,
   xclip,
   darwin,
+  nix-update-script,
 }:
 let
   pname = "gitui";
@@ -56,6 +57,10 @@ rustPlatform.buildRustPackage {
     "--skip=keys::key_config::tests::test_symbolic_links"
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=unstable" ];
+  };
+
   meta = {
     changelog = "https://github.com/extrawurst/gitui/blob/v${version}/CHANGELOG.md";
     description = "Blazing fast terminal-ui for Git written in Rust";
