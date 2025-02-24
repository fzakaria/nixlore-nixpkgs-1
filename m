From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.craft-parts: 2.6.1 -> 2.6.2
Date: Mon, 24 Feb 2025 11:10:03 +0000
Message-ID: <384738.patch.adc4aa32620e@nixpkgs.nixlore.dev>
In-Reply-To: <384738@nixpkgs.nixlore.dev>
References: <384738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384738/commits/adc4aa32620ecdd15f08135bae80a27198c2737e
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../craft-parts/bash-path.patch               | 19 +++++++++----------
 .../python-modules/craft-parts/default.nix    |  4 ++--
 2 files changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/craft-parts/bash-path.patch b/pkgs/development/python-modules/craft-parts/bash-path.patch
index f684b3bf6920..3daa35310099 100644
--- a/pkgs/development/python-modules/craft-parts/bash-path.patch
+++ b/pkgs/development/python-modules/craft-parts/bash-path.patch
@@ -29,14 +29,13 @@ index f2b4064..cb4e9e8 100644
      @override
      def get_build_environment(self) -> dict[str, str]:
 diff --git a/craft_parts/plugins/validator.py b/craft_parts/plugins/validator.py
-index 5b4c735..8ff30c2 100644
+index 5b4c735..d7a446e 100644
 --- a/craft_parts/plugins/validator.py
 +++ b/craft_parts/plugins/validator.py
-@@ -141,9 +141,9 @@ class PluginEnvironmentValidator:
-             print(self._env, file=env_file)
+@@ -142,8 +142,9 @@ class PluginEnvironmentValidator:
              print(cmd, file=env_file)
              env_file.flush()
--
+ 
 +            import shutil
              proc = subprocess.run(
 -                ["/bin/bash", env_file.name],
@@ -45,7 +44,7 @@ index 5b4c735..8ff30c2 100644
                  capture_output=True,
                  text=True,
 diff --git a/tests/unit/executor/test_step_handler.py b/tests/unit/executor/test_step_handler.py
-index 4e73c2b..b762fb8 100644
+index 4e73c2b..a5f9374 100644
 --- a/tests/unit/executor/test_step_handler.py
 +++ b/tests/unit/executor/test_step_handler.py
 @@ -209,9 +209,10 @@ class TestStepHandlerBuiltins:
@@ -56,21 +55,21 @@ index 4e73c2b..b762fb8 100644
              assert file.read() == dedent(
                  f"""\
 -                #!/bin/bash
-+                #!{shutil.which('bash')}
++                #!{shutil.which("bash")}
                  set -euo pipefail
                  source {environment_script_path}
                  set -x
 diff --git a/tests/unit/utils/test_process.py b/tests/unit/utils/test_process.py
-index 84b29ad..dc2d772 100644
+index a025494..a76cfa2 100644
 --- a/tests/unit/utils/test_process.py
 +++ b/tests/unit/utils/test_process.py
 @@ -33,7 +33,8 @@ _RUN_TEST_CASES = [
  
  @pytest.mark.parametrize(("out", "err"), _RUN_TEST_CASES)
  def test_run(out, err):
--    result = process.run(["/usr/bin/sh", "-c", f"echo {out};sleep 0;echo {err} >&2"])
+-    result = process.run(["/usr/bin/sh", "-c", f"echo {out};sleep 0.1;echo {err} >&2"])
 +    import shutil
-+    result = process.run([shutil.which("sh"), "-c", f"echo {out};sleep 0;echo {err} >&2"])
++    result = process.run([shutil.which("sh"), "-c", f"echo {out};sleep 0.1;echo {err} >&2"])
      assert result.returncode == 0
      assert result.stdout == (out + "\n").encode()
      assert result.stderr == (err + "\n").encode()
@@ -95,5 +94,5 @@ index 84b29ad..dc2d772 100644
 -            "/usr/bin/sh",
 +            shutil.which("sh"),
              "-c",
-             f"echo {out};sleep 0;echo {err} >&2; echo -n {out}|socat - UNIX-CONNECT:{new_dir}/test.socket",
+             f"echo {out};sleep 0.1;echo {err} >&2; echo -n {out}|socat - UNIX-CONNECT:{new_dir}/test.socket",
          ],
diff --git a/pkgs/development/python-modules/craft-parts/default.nix b/pkgs/development/python-modules/craft-parts/default.nix
index ac6dcf7cdfde..636fde33039f 100644
--- a/pkgs/development/python-modules/craft-parts/default.nix
+++ b/pkgs/development/python-modules/craft-parts/default.nix
@@ -28,7 +28,7 @@
 
 buildPythonPackage rec {
   pname = "craft-parts";
-  version = "2.6.1";
+  version = "2.6.2";
 
   pyproject = true;
 
@@ -36,7 +36,7 @@ buildPythonPackage rec {
     owner = "canonical";
     repo = "craft-parts";
     tag = version;
-    hash = "sha256-KQS4jjA66rROglOrGR7UofJL+oYEEC2X+o6pROrR5r4=";
+    hash = "sha256-3NFbAxgY183RmZ+ats6M5WM07VO2amj7EdqMCLcKNvI=";
   };
 
   patches = [ ./bash-path.patch ];
