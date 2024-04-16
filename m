From: "nullishamy" <git@amyerskine.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logpipe: init at 0.0.5
Date: Tue, 16 Apr 2024 17:40:46 +0000
Message-ID: <304596.patch.9e77f8c28903@nixpkgs.nixlore.dev>
In-Reply-To: <304596@nixpkgs.nixlore.dev>
References: <304596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304596/commits/9e77f8c2890376ebd2280a5caee7be8cf9d80510
X-GitHub-Login: nullishamy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logpipe/package.nix | 54 +++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/lo/logpipe/package.nix

diff --git a/pkgs/by-name/lo/logpipe/package.nix b/pkgs/by-name/lo/logpipe/package.nix
new file mode 100644
index 000000000000..e693ab0baf3f
--- /dev/null
+++ b/pkgs/by-name/lo/logpipe/package.nix
@@ -0,0 +1,54 @@
+{ lib, buildNpmPackage, fetchFromGitHub }:
+
+let
+  pname = "logpipe";
+  version = "0.0.5";
+
+  packageLock =
+  let
+    name = "@emnudge/logpipe";
+  in
+  {
+    inherit version name;
+    lockfileVersion = 3;
+    requires = true;
+    packages= {
+      "\"\"" = {
+        inherit version name;
+        license = "MIT";
+        bin = {
+          "${pname}" = "index.mjs";
+        };
+      };
+    };
+  };
+in
+buildNpmPackage rec {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "EmNudge";
+    repo = pname;
+    rev = "af21baaca4d4779479c9307e9b844cafdb4507f2";
+    hash = "sha256-0/8um5HaiGfGd0hfproUDZklbCxcxImlPzFQx7VpvzM=";
+  };
+
+  # We have no deps, but no lockfile exists upstream. Fudge an empty one.
+  npmDepsHash = "sha256-1ZRmgKrlPQEGDqmqEq9DEg7fowT8dIIZ4xSHTKHdBGg=";
+  postPatch = ''
+    echo '${builtins.toJSON packageLock}' > package-lock.json
+    mkdir node_modules
+  '';
+  forceEmptyCache = true;
+
+  # dontNpmInstall = true;
+  dontNpmBuild = true;
+
+  meta = with lib; {
+    description = "Inspect your logs";
+    homepage = "https://logpipe.emnudge.dev/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ nullishamy ];
+    mainProgram = "logpipe";
+  };
+}
