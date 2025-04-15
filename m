From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shell-gpt: add litellm dependency
Date: Tue, 15 Apr 2025 06:39:32 +0000
Message-ID: <398777.patch.b782fd2e9d26@nixpkgs.nixlore.dev>
In-Reply-To: <398777@nixpkgs.nixlore.dev>
References: <398777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398777/commits/b782fd2e9d2697c4829d74d027ff140a8478d74e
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
 
