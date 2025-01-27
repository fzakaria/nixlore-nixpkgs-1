From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] voicevox-engine: fix with poetry-core >=2.0
Date: Mon, 27 Jan 2025 01:19:53 +0000
Message-ID: <377185.patch.0d668d78a09c@nixpkgs.nixlore.dev>
In-Reply-To: <377185@nixpkgs.nixlore.dev>
References: <377185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377185/commits/0d668d78a09c3bbbb8e7725f9942f3ccb2ebc801
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://python-poetry.org/blog/announcing-poetry-2.0.0#consistent-include-behavior
---
 pkgs/by-name/vo/voicevox-engine/make-installable.patch | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vo/voicevox-engine/make-installable.patch b/pkgs/by-name/vo/voicevox-engine/make-installable.patch
index 6cc3b04ad05b..ba1c7a00cb56 100644
--- a/pkgs/by-name/vo/voicevox-engine/make-installable.patch
+++ b/pkgs/by-name/vo/voicevox-engine/make-installable.patch
@@ -2,7 +2,7 @@ diff --git a/pyproject.toml b/pyproject.toml
 index fa23446..6a7705c 100644
 --- a/pyproject.toml
 +++ b/pyproject.toml
-@@ -40,7 +40,15 @@ use_parentheses = true
+@@ -40,7 +40,20 @@ use_parentheses = true
  datas = "datas" # PyInstaller's argument
  
  [tool.poetry]
@@ -12,7 +12,12 @@ index fa23446..6a7705c 100644
 +authors = []
 +description = ""
 +packages = [ { include = "voicevox_engine" } ]
-+include = [ "resources/**/*", "run.py", "engine_manifest.json", "presets.yaml"]
++include = [
++  { path = "resources/**/*", format = ["sdist", "wheel"] },
++  { path = "run.py", format = ["sdist", "wheel"] },
++  { path = "engine_manifest.json", format = ["sdist", "wheel"] },
++  { path = "presets.yaml", format = ["sdist", "wheel"] }
++]
 +
 +[tool.poetry.scripts]
 +voicevox-engine = "run:main"
