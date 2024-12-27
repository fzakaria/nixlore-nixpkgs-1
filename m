From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpt4all: add passthru.updateScript
Date: Fri, 27 Dec 2024 19:55:10 +0000
Message-ID: <368628.patch.4bbc2b374ed6@nixpkgs.nixlore.dev>
In-Reply-To: <368628@nixpkgs.nixlore.dev>
References: <368628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368628/commits/4bbc2b374ed6edb4cb0095e99f6c1ea0c4a80dc9
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpt4all/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gp/gpt4all/package.nix b/pkgs/by-name/gp/gpt4all/package.nix
index 118df97d6797..4175113edc02 100644
--- a/pkgs/by-name/gp/gpt4all/package.nix
+++ b/pkgs/by-name/gp/gpt4all/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   fetchurl,
   fetchpatch,
+  nix-update-script,
   cmake,
   qt6,
   fmt,
@@ -101,6 +102,8 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'Exec=chat' 'Exec=${finalAttrs.meta.mainProgram}'
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     changelog = "https://github.com/nomic-ai/gpt4all/releases/tag/v${finalAttrs.version}";
     description = "Free-to-use, locally running, privacy-aware chatbot. No GPU or internet required";
