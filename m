From: "Benjamin Hajdukiewicz" <70604257+katanallama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] patch to create cache data parent directories
Date: Thu, 11 Apr 2024 13:00:50 +0000
Message-ID: <303350.patch.9be05def7716@nixpkgs.nixlore.dev>
In-Reply-To: <303350@nixpkgs.nixlore.dev>
References: <303350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303350/commits/9be05def7716a6ccec83d83e05d4a2ea364ea428
X-GitHub-Login: katanallama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ydata-profiling/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ydata-profiling/default.nix b/pkgs/development/python-modules/ydata-profiling/default.nix
index 244799bbc05e..84e82a65ea9f 100644
--- a/pkgs/development/python-modules/ydata-profiling/default.nix
+++ b/pkgs/development/python-modules/ydata-profiling/default.nix
@@ -70,6 +70,8 @@ buildPythonPackage rec {
   postPatch = ''
     substituteInPlace src/ydata_profiling/utils/paths.py \
       --replace "    return get_project_root()" "    return Path.home() / '.cache/ydata-profiling'"
+    substituteInPlace src/ydata_profiling/utils/cache.py \
+      --replace "    data_path.mkdir(exist_ok=True)" "    data_path.mkdir(parents=True, exist_ok=True)"
   '';
 
   disabledTestPaths = [
