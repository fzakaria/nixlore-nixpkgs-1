From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] lib/tests/modules: Test missing option meta definition
Date: Wed, 11 Sep 2024 14:01:51 +0000
Message-ID: <341199.patch.f6107f47a1f5@nixpkgs.nixlore.dev>
In-Reply-To: <341199@nixpkgs.nixlore.dev>
References: <341199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341199/commits/f6107f47a1f54df570c0465b3ceaf44b6920eda5
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                       | 1 +
 lib/tests/modules/option-meta-required.nix | 2 ++
 lib/tests/modules/option-meta.nix          | 3 +++
 3 files changed, 6 insertions(+)

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 950afba9653a..7ff0b5644f89 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -151,6 +151,7 @@ checkConfigError '.*A definition for option .bad. is not of type .non-empty .lis
 checkConfigOutput '^true$' options.foo.meta.required ./option-meta.nix
 checkConfigError '.*The option .options\.undeclared\.meta\.reuired. does not exist.*' options.undeclared.meta.reuired ./option-meta.nix
 checkConfigError '.*option-meta\.nix:[0-9]+:[0-9]+.: false' options.undeclared.meta.reuired ./option-meta.nix
+checkConfigError '.*The option .options\.missingDef\.meta\.required. was accessed but has no value defined\. Try setting the option.*' options.missingDef.meta.required ./option-meta.nix
 
 # types.attrTag
 checkConfigOutput '^true$' config.okChecks ./types-attrTag.nix
diff --git a/lib/tests/modules/option-meta-required.nix b/lib/tests/modules/option-meta-required.nix
index 2bc2f646f5e0..3114d1b89be3 100644
--- a/lib/tests/modules/option-meta-required.nix
+++ b/lib/tests/modules/option-meta-required.nix
@@ -7,6 +7,8 @@ in
     required = lib.mkOption {
       type = types.bool;
       description = "Whether an option is required or something; just an example meta attribute for testing.";
+      # Most meta options should have a default, but for this test we don't define,
+      # as missingDef in ./option-meta.nix relies on this.
     };
   };
 }
diff --git a/lib/tests/modules/option-meta.nix b/lib/tests/modules/option-meta.nix
index 1b5590c9255a..caa3375f53bf 100644
--- a/lib/tests/modules/option-meta.nix
+++ b/lib/tests/modules/option-meta.nix
@@ -16,6 +16,9 @@ in
       # typo, no q
       meta.reuired = false;
     };
+    missingDef = mkOption {
+      type = lib.types.str;
+    };
   };
   config = {
     foo = "bar";
