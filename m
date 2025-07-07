From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.redis-lwt: init at 0.8
Date: Mon, 07 Jul 2025 18:46:31 +0000
Message-ID: <423287.patch.9a88eb0da981@nixpkgs.nixlore.dev>
In-Reply-To: <423287@nixpkgs.nixlore.dev>
References: <423287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423287/commits/9a88eb0da98124975484eaadaa2b9b478f555557
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/redis/lwt.nix | 19 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix            |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/redis/lwt.nix

diff --git a/pkgs/development/ocaml-modules/redis/lwt.nix b/pkgs/development/ocaml-modules/redis/lwt.nix
new file mode 100644
index 000000000000..b4d019d91cb7
--- /dev/null
+++ b/pkgs/development/ocaml-modules/redis/lwt.nix
@@ -0,0 +1,19 @@
+{
+  buildDunePackage,
+  redis,
+  lwt,
+}:
+
+buildDunePackage {
+  pname = "redis-lwt";
+  inherit (redis) version src;
+
+  propagatedBuildInputs = [
+    redis
+    lwt
+  ];
+
+  meta = redis.meta // {
+    description = "Redis client (Lwt interface)";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 173cada7dd1d..7448e14dc05e 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1849,6 +1849,8 @@ let
 
         redis = callPackage ../development/ocaml-modules/redis/default.nix { };
 
+        redis-lwt = callPackage ../development/ocaml-modules/redis/lwt.nix { };
+
         reperf = callPackage ../development/ocaml-modules/reperf { };
 
         repr = callPackage ../development/ocaml-modules/repr { };
