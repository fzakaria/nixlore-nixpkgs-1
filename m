From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shell-gpt: add litellm dependency
Date: Wed, 05 Feb 2025 08:53:22 +0000
Message-ID: <379539.patch.da20436fa4e5@nixpkgs.nixlore.dev>
In-Reply-To: <379539@nixpkgs.nixlore.dev>
References: <379539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379539/commits/da20436fa4e52803af7af79bb6028532dd5dd082
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shell-gpt/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sh/shell-gpt/package.nix b/pkgs/by-name/sh/shell-gpt/package.nix
index 87442def7299..ca9eb8895e77 100644
--- a/pkgs/by-name/sh/shell-gpt/package.nix
+++ b/pkgs/by-name/sh/shell-gpt/package.nix
@@ -30,11 +30,16 @@ python3.pkgs.buildPythonApplication rec {
     click
     distro
     instructor
+    litellm
     openai
     rich
     typer
   ];
 
+  buildInputs = with python3.pkgs; [
+    litellm
+  ];
+
   # Tests want to read the OpenAI API key from stdin
   doCheck = false;
 
