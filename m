From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] maintainers/scripts/check-by-name.sh: Introduce symlink alias
Date: Sat, 16 Dec 2023 02:22:03 +0000
Message-ID: <274591.patch.f882df781ca7@nixpkgs.nixlore.dev>
In-Reply-To: <274591@nixpkgs.nixlore.dev>
References: <274591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274591/commits/f882df781ca7eab4ee66fa31dda445937ccaedd3
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/check-by-name.yml  | 2 +-
 maintainers/scripts/README.md        | 4 ++++
 maintainers/scripts/check-by-name.sh | 1 +
 3 files changed, 6 insertions(+), 1 deletion(-)
 create mode 120000 maintainers/scripts/check-by-name.sh

diff --git a/.github/workflows/check-by-name.yml b/.github/workflows/check-by-name.yml
index a761f6cae09b..06fefcb6759b 100644
--- a/.github/workflows/check-by-name.yml
+++ b/.github/workflows/check-by-name.yml
@@ -91,6 +91,6 @@ jobs:
             exit 0
           else
             exitCode=$?
-            echo "To run locally: ./pkgs/test/nixpkgs-check-by-name/scripts/run-local.sh $GITHUB_BASE_REF https://github.com/$GITHUB_REPOSITORY.git"
+            echo "To run locally: ./maintainers/scripts/check-by-name.sh $GITHUB_BASE_REF https://github.com/$GITHUB_REPOSITORY.git"
             exit "$exitCode"
           fi
diff --git a/maintainers/scripts/README.md b/maintainers/scripts/README.md
index 2b99a4e75114..f8fc7aff955d 100644
--- a/maintainers/scripts/README.md
+++ b/maintainers/scripts/README.md
@@ -9,6 +9,10 @@ What follows is a (very incomplete) overview of available scripts.
 
 ## Metadata
 
+### `check-by-name.sh`
+
+An alias for `pkgs/test/nixpkgs-check-by-name/scripts/run-local.sh`, see [documentation](../../pkgs/test/nixpkgs-check-by-name/scripts/README.md).
+
 ### `get-maintainer.sh`
 
 `get-maintainer.sh [selector] value` returns a JSON object describing
diff --git a/maintainers/scripts/check-by-name.sh b/maintainers/scripts/check-by-name.sh
new file mode 120000
index 000000000000..545dbedf0a31
--- /dev/null
+++ b/maintainers/scripts/check-by-name.sh
@@ -0,0 +1 @@
+../../pkgs/test/nixpkgs-check-by-name/scripts/run-local.sh
\ No newline at end of file
