From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/scripts/validate-commit-titles: Init
Date: Mon, 09 Sep 2024 11:50:00 +0000
Message-ID: <340753.patch.b26b65ceda0b@nixpkgs.nixlore.dev>
In-Reply-To: <340753@nixpkgs.nixlore.dev>
References: <340753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340753/commits/b26b65ceda0b930ad1ca0408dbfea48ec34239d8
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scripts/validate-commit-titles/README.md  |  6 ++
 .../validate-commit-titles/titles-invalid.txt |  2 +
 .../validate-commit-titles/titles-valid.txt   |  6 ++
 .../validate-commit-titles/validate.rs        | 64 +++++++++++++++++++
 4 files changed, 78 insertions(+)
 create mode 100644 maintainers/scripts/validate-commit-titles/README.md
 create mode 100644 maintainers/scripts/validate-commit-titles/titles-invalid.txt
 create mode 100644 maintainers/scripts/validate-commit-titles/titles-valid.txt
 create mode 100755 maintainers/scripts/validate-commit-titles/validate.rs

diff --git a/maintainers/scripts/validate-commit-titles/README.md b/maintainers/scripts/validate-commit-titles/README.md
new file mode 100644
index 000000000000..ddf8c82eca74
--- /dev/null
+++ b/maintainers/scripts/validate-commit-titles/README.md
@@ -0,0 +1,6 @@
+program to verify nixpkgs git commit titles
+
+title conventions
+
+https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes
+https://github.com/NixOS/ofborg#automatic-building
diff --git a/maintainers/scripts/validate-commit-titles/titles-invalid.txt b/maintainers/scripts/validate-commit-titles/titles-invalid.txt
new file mode 100644
index 000000000000..cb2961e4feb9
--- /dev/null
+++ b/maintainers/scripts/validate-commit-titles/titles-invalid.txt
@@ -0,0 +1,2 @@
+gupnp{_1_6}: fix cross
+Add alsa-plugins path to ALSA_PLUGIN_DIR
diff --git a/maintainers/scripts/validate-commit-titles/titles-valid.txt b/maintainers/scripts/validate-commit-titles/titles-valid.txt
new file mode 100644
index 000000000000..0faf93c0b61a
--- /dev/null
+++ b/maintainers/scripts/validate-commit-titles/titles-valid.txt
@@ -0,0 +1,6 @@
+nginx: init at 2.0.1
+firefox: 54.0.1 -> 55
+nixos/hydra: add bazBaz option
+treewide: migrate more packages to scons_latest
+gupnp,gnupnp_1_6: fix cross
+gupnp{,_1_6}: fix cross
diff --git a/maintainers/scripts/validate-commit-titles/validate.rs b/maintainers/scripts/validate-commit-titles/validate.rs
new file mode 100755
index 000000000000..f1c72d6fe221
--- /dev/null
+++ b/maintainers/scripts/validate-commit-titles/validate.rs
@@ -0,0 +1,64 @@
+#!/usr/bin/env nix-shell
+//! ```cargo
+//! [dependencies]
+//! regex = "1"
+//! ```
+
+use std::{fs::read_to_string, process::{Command, Stdio, ExitCode}};
+use regex::Regex;
+/*
+#!nix-shell -i rust-script -p rustc -p rust-script -p cargo -p gh -p jq --
+*/
+
+fn validate(titles: Vec<&str>) -> bool {
+    let re = Regex::new(r"^[^{]+:.+$").unwrap();
+    let mut invalid_titles_found = false;
+    for title in titles {
+        if !re.is_match(title) {
+            invalid_titles_found = true;
+            eprintln!("title '{}' is not valid", title);
+        }
+    }
+    return invalid_titles_found
+}
+
+fn main() -> ExitCode {
+
+    let commits = Command::new("gh")
+        .args(["pr", "view", "--json", "commits" ])
+        .stdout(Stdio::piped())
+        .spawn()
+        .unwrap();
+
+    let stdout = Command::new("jq")
+        .args([ ".[] | .[].messageHeadline", "--raw-output" ])
+        .stdin(Stdio::from(commits.stdout.unwrap()))
+        .output()
+        .unwrap()
+        .stdout;
+
+    let binding = String::from_utf8(stdout).unwrap();
+    let titles = binding.split_terminator("\n").collect();
+
+    let invalid_titles_found = validate(titles);
+
+    if invalid_titles_found {
+        return ExitCode::FAILURE;
+    }
+
+    return ExitCode::SUCCESS;
+
+}
+
+#[test]
+fn check_validate() {
+    let valid_file = read_to_string("./titles-valid.txt").expect("couldn't read titles-valid.txt");
+    let invalid_file = read_to_string("./titles-invalid.txt").expect("couldn't read titles-invalid.txt");
+
+    let mut combined: String = valid_file.to_owned();
+    combined.push_str(&invalid_file);
+
+    validate(combined.split_terminator("\n").collect())
+
+}
+// vim: ft=rust
