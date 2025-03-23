From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/postgresql: add docs about procedural languages
Date: Sun, 23 Mar 2025 14:10:06 +0000
Message-ID: <392399.patch.0bc099abd698@nixpkgs.nixlore.dev>
In-Reply-To: <392399@nixpkgs.nixlore.dev>
References: <392399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392399/commits/0bc099abd6989a3053b930c5657494329c048749
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json               |  3 ++
 .../modules/services/databases/postgresql.md  | 31 +++++++++++++++++++
 2 files changed, 34 insertions(+)

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 29f7f9d51996..11c6c5813114 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1253,6 +1253,9 @@
   "module-services-postgres-plugins": [
     "index.html#module-services-postgres-plugins"
   ],
+  "module-services-postgres-pls": [
+    "index.html#module-services-postgres-pls"
+  ],
   "module-services-postgres-jit": [
     "index.html#module-services-postgres-jit"
   ],
diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
index 08461547a367..957c5e40a628 100644
--- a/nixos/modules/services/databases/postgresql.md
+++ b/nixos/modules/services/databases/postgresql.md
@@ -327,6 +327,37 @@ self: super: {
 }
 ```
 
+## Procedural Languages {#module-services-postgres-pls}
+
+PostgreSQL ships the additional procedural languages PL/Perl, PL/Python and PL/Tcl as extensions.
+They are packaged as plugins and can be made available in the same way as external extensions:
+```nix
+{
+  services.postgresql.extensions = ps: with ps; [
+    plperl
+    plpython3
+    pltcl
+  ];
+}
+```
+
+Each procedural language plugin provides a `.withPackages` helper to make language specific packages available at run-time.
+
+For example, to make `python3Packages.base58` available:
+```nix
+{
+  services.postgresql.extensions = pgps: with pgps; [
+    (plpython3.withPackages (pyps: with pyps; [ base58 ]))
+  ];
+}
+```
+
+This currently works for:
+- `plperl` by re-using `perl.withPackages`
+- `plpython3` by re-using `python3.withPackages`
+- `plr` by exposing `rPackages`
+- `pltcl` by exposing `tclPackages`
+
 ## JIT (Just-In-Time compilation) {#module-services-postgres-jit}
 
 [JIT](https://www.postgresql.org/docs/current/jit-reason.html)-support in the PostgreSQL package
