From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .gitignore: ignore .direnv
Date: Fri, 12 Jul 2024 21:51:49 +0000
Message-ID: <326663.patch.fe656cbe3216@nixpkgs.nixlore.dev>
In-Reply-To: <326663@nixpkgs.nixlore.dev>
References: <326663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326663/commits/fe656cbe321651ab51215197e9174594c5a2ea06
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a rule to .gitignore to exclude .direnv, the name of the temporary
directory created by direnv, from the source tree.

Commit f0160baa7af8 (".envrc: init for new shell.nix") is introduced to
the "master" branch, invoking an official .envrc direnv configuration
when a developer enters the Nixpkgs source directory.

When checking out the stable-release branches, the rule to exclude the
temporary directory .direnv got lost from .gitignore, and the temporary
directory became visible to source control, creating a risk of polluting
the source tree.

This patch backports the .gitignore rule against .direnv to the stable
release branch and eliminates such risk of pollution.

Even though the necessity of .envrc inside the source tree is under
debate, the opinions from both sides support the non-negligible use of
direct as a developer tool by Nixpkgs contributors, and it would be
beneficial to have a .gitignore rule to exclude the corresponding
temporary files whether we have an official .envrc or not.

Partially backport f0160baa7af871ec9fed4e9ec6758104e6c8e0a0
---
 .gitignore | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.gitignore b/.gitignore
index 2753c9073832..db5517cfde91 100644
--- a/.gitignore
+++ b/.gitignore
@@ -19,6 +19,7 @@ tags
 /doc/manual.pdf
 /source/
 .version-suffix
+.direnv
 
 .DS_Store
 .mypy_cache
