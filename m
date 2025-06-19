From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ISSUE_TEMPLATES: refactor
Date: Thu, 19 Jun 2025 14:36:45 +0000
Message-ID: <418174.patch.3ae647a751aa@nixpkgs.nixlore.dev>
In-Reply-To: <418174@nixpkgs.nixlore.dev>
References: <418174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418174/commits/3ae647a751aaabaf63960914fe660e2b66d23ef4
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/ISSUE_TEMPLATE.md                     |  6 -----
 .github/ISSUE_TEMPLATE/01_bug_report.yml      | 21 ++++++++++------
 .../ISSUE_TEMPLATE/02_bug_report_darwin.yml   | 21 ++++++++++------
 .../ISSUE_TEMPLATE/03_bug_report_nixos.yml    | 19 ++++++++++-----
 .github/ISSUE_TEMPLATE/04_build_failure.yml   | 24 ++++++++++---------
 .github/ISSUE_TEMPLATE/05_update_request.yml  | 15 ++++++------
 .github/ISSUE_TEMPLATE/06_module_request.yml  | 11 ++++-----
 .../ISSUE_TEMPLATE/07_backport_request.yml    |  3 +++
 .../08_documentation_request.yml              | 11 +++++++--
 .../09_unreproducible_package.yml             |  5 +++-
 .github/ISSUE_TEMPLATE/config.yml             |  1 +
 11 files changed, 84 insertions(+), 53 deletions(-)
 delete mode 100644 .github/ISSUE_TEMPLATE.md
 create mode 100644 .github/ISSUE_TEMPLATE/config.yml

diff --git a/.github/ISSUE_TEMPLATE.md b/.github/ISSUE_TEMPLATE.md
deleted file mode 100644
index 80ca7d59cba3..000000000000
--- a/.github/ISSUE_TEMPLATE.md
+++ /dev/null
@@ -1,6 +0,0 @@
-<!--
-    Please note: This blank issue template is meant for extraordinary issues
-    that do not fit the templates. Unless you know your issue is relevant to
-    Nixpkgs and requires the free-form blank issue, please use the issue
-    templates instead.
--->
diff --git a/.github/ISSUE_TEMPLATE/01_bug_report.yml b/.github/ISSUE_TEMPLATE/01_bug_report.yml
index e0ec7544c83b..2fb17aca9e48 100644
--- a/.github/ISSUE_TEMPLATE/01_bug_report.yml
+++ b/.github/ISSUE_TEMPLATE/01_bug_report.yml
@@ -34,11 +34,9 @@ body:
 
         If you are using an older version, please update to the latest stable version and check if the issue persists before continuing this bug report.
       options:
-        - "Please select a version."
-        - "- Unstable (25.11)"
-        - "- Stable (25.05)"
-        - "- Previous Stable (24.11)"
-      default: 0
+        - "Unstable (25.11)"
+        - "Stable (25.05)"
+        - "Previous Stable (24.11)"
     validations:
       required: true
   - type: "textarea"
@@ -46,6 +44,7 @@ body:
     attributes:
       label: "Describe the bug"
       description: "Please include a clear and concise description of what the issue is."
+      placeholder: "I get ... error when I ..."
     validations:
       required: true
   - type: "textarea"
@@ -53,6 +52,10 @@ body:
     attributes:
       label: "Steps to reproduce"
       description: "Please include a step-by-step guide for reproducing this issue. Consider writing in concise, numbered bullet points to ensure that Nixpkgs developers can retrace your steps."
+      placeholder: |
+        1. First step...
+        2. Second step...
+        3. See error...
     validations:
       required: true
   - type: "input"
@@ -60,6 +63,7 @@ body:
     attributes:
       label: "Expected behaviour"
       description: "Please write a concise description of what was supposed to happen."
+      placeholder: "I expected the package to do X, but it did Y"
     validations:
       required: true
   - type: "textarea"
@@ -69,6 +73,7 @@ body:
       description: |
         If applicable, add screenshots to help explain your problem.
         If you need help uploading images to GitHub, please review the [relevant documentation](https://docs.github.com/en/get-started/writing-on-github/getting-started-with-writing-and-formatting-on-github/basic-writing-and-formatting-syntax#uploading-assets).
+      placeholder: "Drag and drop screenshots here or paste them"
     validations:
       required: false
   - type: "textarea"
@@ -79,6 +84,7 @@ body:
         If applicable, copy and paste any relevant log output.
         This will be automatically formatted into code, so no need for backticks.
       render: "console"
+      placeholder: "Paste relevant log output here"
     validations:
       required: false
   - type: "textarea"
@@ -93,6 +99,7 @@ body:
     attributes:
       label: "System metadata"
       description: "Please run `nix-shell -p nix-info --run \"nix-info -m\"` on a terminal and paste the output of that command here."
+      placeholder: "Output of: nix-shell -p nix-info --run \"nix-info -m\""
     validations:
       required: true
   - type: "textarea"
@@ -100,7 +107,7 @@ body:
     attributes:
       label: "Notify maintainers"
       description: |
-        Please mention the people who are in the **Maintainers** list of the offending package. This is done by by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.
+        Please mention the people who are in the **Maintainers** list of the offending package. This is done by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.
       value: |2
 
 
@@ -118,7 +125,7 @@ body:
       options:
         - label: "I assert that this is a bug and not a support request."
           required: true
-        - label: "I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). "
+        - label: "I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22)."
           required: true
         - label: "I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it."
           required: true
diff --git a/.github/ISSUE_TEMPLATE/02_bug_report_darwin.yml b/.github/ISSUE_TEMPLATE/02_bug_report_darwin.yml
index 980c7dd2bb2c..7375589f675a 100644
--- a/.github/ISSUE_TEMPLATE/02_bug_report_darwin.yml
+++ b/.github/ISSUE_TEMPLATE/02_bug_report_darwin.yml
@@ -34,11 +34,9 @@ body:
 
         If you are using an older version, please update to the latest stable version and check if the issue persists before continuing this bug report.
       options:
-        - "Please select a version."
-        - "- Unstable (25.11)"
-        - "- Stable (25.05)"
-        - "- Previous Stable (24.11)"
-      default: 0
+        - "Unstable (25.11)"
+        - "Stable (25.05)"
+        - "Previous Stable (24.11)"
     validations:
       required: true
   - type: "textarea"
@@ -46,6 +44,7 @@ body:
     attributes:
       label: "Describe the bug"
       description: "Please include a clear and concise description of what the issue is."
+      placeholder: "I get ... error when I ..."
     validations:
       required: true
   - type: "textarea"
@@ -53,6 +52,10 @@ body:
     attributes:
       label: "Steps to reproduce"
       description: "Please include a step-by-step guide for reproducing this issue. Consider writing in concise, numbered bullet points to ensure that Nixpkgs developers can retrace your steps."
+      placeholder: |
+        1. First step...
+        2. Second step...
+        3. See error...
     validations:
       required: true
   - type: "input"
@@ -60,6 +63,7 @@ body:
     attributes:
       label: "Expected behaviour"
       description: "Please write a concise description of what was supposed to happen."
+      placeholder: "I expected the package to do X, but it did Y"
     validations:
       required: true
   - type: "textarea"
@@ -69,6 +73,7 @@ body:
       description: |
         If applicable, add screenshots to help explain your problem.
         If you need help uploading images to GitHub, please review the [relevant documentation](https://docs.github.com/en/get-started/writing-on-github/getting-started-with-writing-and-formatting-on-github/basic-writing-and-formatting-syntax#uploading-assets).
+      placeholder: "Drag and drop screenshots here or paste them"
     validations:
       required: false
   - type: "textarea"
@@ -79,6 +84,7 @@ body:
         If applicable, copy and paste any relevant log output.
         This will be automatically formatted into code, so no need for backticks.
       render: "console"
+      placeholder: "Paste relevant log output here"
     validations:
       required: false
   - type: "textarea"
@@ -93,6 +99,7 @@ body:
     attributes:
       label: "System metadata"
       description: "Please run `nix-shell -p nix-info --run \"nix-info -m\"` on a terminal and paste the output of that command here."
+      placeholder: "Output of: nix-shell -p nix-info --run \"nix-info -m\""
     validations:
       required: true
   - type: "dropdown"
@@ -112,7 +119,7 @@ body:
     attributes:
       label: "Notify maintainers"
       description: |
-        Please mention the people who are in the **Maintainers** list of the offending package. This is done by by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.
+        Please mention the people who are in the **Maintainers** list of the offending package. This is done by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.
 
         If this issue is related to the Darwin packaging architecture as a whole, or is related to the core Darwin frameworks, consider mentioning the `@NixOS/darwin-core` team.
       value: |2
@@ -132,7 +139,7 @@ body:
       options:
         - label: "I assert that this is a bug and not a support request."
           required: true
-        - label: "I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). "
+        - label: "I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22)."
           required: true
         - label: "I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it."
           required: true
diff --git a/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml b/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml
index 9a6834cf9810..2062566d84bd 100644
--- a/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml
+++ b/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml
@@ -34,11 +34,9 @@ body:
 
         If you are using an older version, please update to the latest stable version and check if the issue persists before continuing this bug report.
       options:
-        - "Please select a version."
-        - "- Unstable (25.11)"
-        - "- Stable (25.05)"
-        - "- Previous Stable (24.11)"
-      default: 0
+        - "Unstable (25.11)"
+        - "Stable (25.05)"
+        - "Previous Stable (24.11)"
     validations:
       required: true
   - type: "textarea"
@@ -46,6 +44,7 @@ body:
     attributes:
       label: "Describe the bug"
       description: "Please include a clear and concise description of what the issue is."
+      placeholder: "I get ... error when I ..."
     validations:
       required: true
   - type: "textarea"
@@ -53,6 +52,10 @@ body:
     attributes:
       label: "Steps to reproduce"
       description: "Please include a step-by-step guide for reproducing this issue. Consider writing in concise, numbered bullet points to ensure that Nixpkgs developers can retrace your steps."
+      placeholder: |
+        1. Enable/configure module in configuration.nix...
+        2. Run nixos-rebuild switch...
+        3. See error...
     validations:
       required: true
   - type: "input"
@@ -60,6 +63,7 @@ body:
     attributes:
       label: "Expected behaviour"
       description: "Please write a concise description of what was supposed to happen."
+      placeholder: "I expected the module to do X, but it did Y"
     validations:
       required: true
   - type: "textarea"
@@ -69,6 +73,7 @@ body:
       description: |
         If applicable, add screenshots to help explain your problem.
         If you need help uploading images to GitHub, please review the [relevant documentation](https://docs.github.com/en/get-started/writing-on-github/getting-started-with-writing-and-formatting-on-github/basic-writing-and-formatting-syntax#uploading-assets).
+      placeholder: "Drag and drop screenshots here or paste them"
     validations:
       required: false
   - type: "textarea"
@@ -79,6 +84,7 @@ body:
         If applicable, copy and paste any relevant log output.
         This will be automatically formatted into code, so no need for backticks.
       render: "console"
+      placeholder: "Paste relevant log output here"
     validations:
       required: false
   - type: "textarea"
@@ -93,6 +99,7 @@ body:
     attributes:
       label: "System metadata"
       description: "Please run `nix-shell -p nix-info --run \"nix-info -m\"` on a terminal and paste the output of that command here."
+      placeholder: "Output of: nix-shell -p nix-info --run \"nix-info -m\""
     validations:
       required: true
   - type: "textarea"
@@ -122,7 +129,7 @@ body:
       options:
         - label: "I assert that this is a bug and not a support request."
           required: true
-        - label: "I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). "
+        - label: "I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22)."
           required: true
         - label: "I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it."
           required: true
diff --git a/.github/ISSUE_TEMPLATE/04_build_failure.yml b/.github/ISSUE_TEMPLATE/04_build_failure.yml
index 4060900452a7..68cdc7db52d9 100644
--- a/.github/ISSUE_TEMPLATE/04_build_failure.yml
+++ b/.github/ISSUE_TEMPLATE/04_build_failure.yml
@@ -36,11 +36,9 @@ body:
 
         If you are purposefully trying to build an ancient version of a package in an older Nixpkgs, please coordinate with the [NixOS Archivists](https://matrix.to/#/#archivists:nixos.org).
       options:
-        - "Please select a version."
-        - "- Unstable (25.11)"
-        - "- Stable (25.05)"
-        - "- Previous Stable (24.11)"
-      default: 0
+        - "Unstable (25.11)"
+        - "Stable (25.05)"
+        - "Previous Stable (24.11)"
     validations:
       required: true
   - type: "textarea"
@@ -48,6 +46,9 @@ body:
     attributes:
       label: "Steps to reproduce"
       description: "Please include a step-by-step guide for reproducing this build failure. Consider writing in concise, numbered bullet points to ensure that Nixpkgs developers can retrace your steps."
+      placeholder: |
+        1. nix-build '<nixpkgs>' -A packagename
+        2. Build fails with error...
     validations:
       required: true
   - type: "dropdown"
@@ -63,15 +64,13 @@ body:
           You can still open a build failure report, but please say '**No, Hydra cannot reproduce this build failure.**' below.
         - If there's a <img src="https://raw.githubusercontent.com/NixOS/hydra/refs/heads/master/src/root/static/images/emojione-question-2754.svg" width="20px" align="top" alt="Gray Question Mark"> icon near the package entry, say '**Hydra is currently rebuilding this package.**'
         - If there's a <img src="https://raw.githubusercontent.com/NixOS/hydra/refs/heads/master/src/root/static/images/emojione-stopsign-1f6d1.svg" width="20px" align="top" alt="Red Stop Sign"> icon near the package entry, then the build job was stopped manually. If this occurs, please coordinate with the [Infrastructure Team](https://matrix.to/#/#infra:nixos.org), and say '**The last build job was manually cancelled.**'
-        - If Hydra isn't supposed to build the package at all, say '**Hydra doesn’t try to build the package.**'
+        - If Hydra isn't supposed to build the package at all, say '**Hydra doesn't try to build the package.**'
       options:
-        - "Please select the Hydra Status."
         - "Yes, Hydra can reproduce this build failure."
         - "No, Hydra cannot reproduce this build failure."
         - "Hydra is currently rebuilding this package."
         - "The last build job was manually cancelled."
-        - "Hydra doesn’t try to build the package."
-      default: 0
+        - "Hydra doesn't try to build the package."
     validations:
       required: true
   - type: "input"
@@ -79,6 +78,7 @@ body:
     attributes:
       label: "Link to Hydra build job"
       description: "If you answered 'yes' in the question above, please copy-and-paste the link to the failing Hydra job here."
+      placeholder: "https://hydra.nixos.org/job/..."
     validations:
       required: false
   - type: "textarea"
@@ -89,6 +89,7 @@ body:
         Please copy and paste the logs from the failed build.
         This will be automatically formatted into code, so no need for backticks.
       render: "console"
+      placeholder: "Paste build logs here"
     validations:
       required: true
   - type: "textarea"
@@ -103,6 +104,7 @@ body:
     attributes:
       label: "System metadata"
       description: "Please run `nix-shell -p nix-info --run \"nix-info -m\"` on a terminal and paste the output of that command here."
+      placeholder: "Output of: nix-shell -p nix-info --run \"nix-info -m\""
     validations:
       required: true
   - type: "textarea"
@@ -110,7 +112,7 @@ body:
     attributes:
       label: "Notify maintainers"
       description: |
-        Please mention the people who are in the **Maintainers** list of the offending package. This is done by by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.
+        Please mention the people who are in the **Maintainers** list of the offending package. This is done by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.
       value: |2
 
 
@@ -128,7 +130,7 @@ body:
       options:
         - label: "I assert that this is a bug and not a support request."
           required: true
-        - label: "I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). "
+        - label: "I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22)."
           required: true
         - label: "I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it."
           required: true
diff --git a/.github/ISSUE_TEMPLATE/05_update_request.yml b/.github/ISSUE_TEMPLATE/05_update_request.yml
index a0f076973d7b..740f989bcc3c 100644
--- a/.github/ISSUE_TEMPLATE/05_update_request.yml
+++ b/.github/ISSUE_TEMPLATE/05_update_request.yml
@@ -36,18 +36,16 @@ body:
 
         If the package has been updated in unstable, but you believe the update should be backported to the stable release of Nixpkgs, please file the '**Request: backport to stable**' form instead.
       options:
-        - "Please select a version."
-        - "- Unstable (25.11)"
-        - "- Stable (25.05)"
-        - "- Previous Stable (24.11)"
-      default: 0
+        - "Unstable (25.11)"
+        - "Stable (25.05)"
+        - "Previous Stable (24.11)"
     validations:
       required: true
   - type: "input"
     id: "name"
     attributes:
       label: "Package name"
-      description: "Please indicate the name of the package."
+      placeholder: "e.g., cowsay"
     validations:
       required: true
   - type: "input"
@@ -55,6 +53,7 @@ body:
     attributes:
       label: "Upstream version"
       description: "Please indicate the latest version of the package."
+      placeholder: "e.g., 1.0.1"
     validations:
       required: true
   - type: "input"
@@ -64,6 +63,7 @@ body:
       description: |
         Please indicate the current version number in Nixpkgs' **unstable** channel. You can check this by setting the [NixOS Package Search](https://search.nixos.org/packages?channel=unstable) channel to 'unstable' and searching for the package.
         If you meant to request an upgrade in the stable channel, please file the '**Request: backport to stable**' form instead.
+      placeholder: "e.g., 1.0.0"
     validations:
       required: true
   - type: "input"
@@ -71,6 +71,7 @@ body:
     attributes:
       label: "Changelog"
       description: "If applicable, please link the upstream changelog for the latest version."
+      placeholder: "e.g., https://github.com/owner/repo/CHANGELOG.md"
     validations:
       required: false
   - type: "textarea"
@@ -85,7 +86,7 @@ body:
     attributes:
       label: "Notify maintainers"
       description: |
-        Please mention the people who are in the **Maintainers** list of the offending package. This is done by by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.
+        Please mention the people who are in the **Maintainers** list of the offending package. This is done by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.
       value: |2
 
 
diff --git a/.github/ISSUE_TEMPLATE/06_module_request.yml b/.github/ISSUE_TEMPLATE/06_module_request.yml
index cdd7908041a5..64c532ddf354 100644
--- a/.github/ISSUE_TEMPLATE/06_module_request.yml
+++ b/.github/ISSUE_TEMPLATE/06_module_request.yml
@@ -34,11 +34,9 @@ body:
 
         If you are using an older or stable version, please update to the latest **unstable** version and check if the module still does not exist before continuing this request.
       options:
-        - "Please select a version."
-        - "- Unstable (25.11)"
-        - "- Stable (25.05)"
-        - "- Previous Stable (24.11)"
-      default: 0
+        - "Unstable (25.11)"
+        - "Stable (25.05)"
+        - "Previous Stable (24.11)"
     validations:
       required: true
   - type: "textarea"
@@ -46,6 +44,7 @@ body:
     attributes:
       label: "Describe the proposed module"
       description: "Please include a clear and concise description of what the module should accomplish."
+      placeholder: "This module should configure X and Y, and provide Z as an option."
     validations:
       required: true
   - type: "textarea"
@@ -60,7 +59,7 @@ body:
     attributes:
       label: "Notify maintainers"
       description: |
-        Please mention the people who are in the **Maintainers** list of the offending package. This is done by by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.
+        If there is already a package for this module, please mention the people who are in the **Maintainers** list of that package. This is done by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.
       value: |2
 
 
diff --git a/.github/ISSUE_TEMPLATE/07_backport_request.yml b/.github/ISSUE_TEMPLATE/07_backport_request.yml
index eb07f62a9ab9..fcabc08f0639 100644
--- a/.github/ISSUE_TEMPLATE/07_backport_request.yml
+++ b/.github/ISSUE_TEMPLATE/07_backport_request.yml
@@ -37,6 +37,7 @@ body:
     attributes:
       label: "Package name"
       description: "Please indicate the name of the package."
+      placeholder: "e.g., cowsay"
     validations:
       required: true
   - type: "input"
@@ -44,6 +45,7 @@ body:
     attributes:
       label: "Version in unstable"
       description: "Please indicate the current version of the package in the unstable channel."
+      placeholder: "e.g., 1.0.1"
     validations:
       required: true
   - type: "input"
@@ -51,6 +53,7 @@ body:
     attributes:
       label: "Version in stable"
       description: "Please indicate the current version of the package in the stable channel."
+      placeholder: "e.g., 1.0.0"
     validations:
       required: true
   - type: "textarea"
diff --git a/.github/ISSUE_TEMPLATE/08_documentation_request.yml b/.github/ISSUE_TEMPLATE/08_documentation_request.yml
index 6879cb48083c..12c64c580a69 100644
--- a/.github/ISSUE_TEMPLATE/08_documentation_request.yml
+++ b/.github/ISSUE_TEMPLATE/08_documentation_request.yml
@@ -30,6 +30,7 @@ body:
     attributes:
       label: "Describe the problem"
       description: "Please include a clear and concise description of what the issue is."
+      placeholder: "This package does not have any NixOS-specific documentation."
     validations:
       required: true
   - type: "textarea"
@@ -39,6 +40,12 @@ body:
       description: |
         If possible, please draft a tentative documentation chapter to resolve this issue.
         Your proposal should be written in CommonMark Markdown, optionally enhanced with [Nix-specific extensions](https://github.com/NixOS/nixpkgs/tree/master/doc#syntax).
+      placeholder: |
+        # Documentation for hello
+
+        ## Overview
+
+        hello is a package that provides a simple hello world program.
       render: "markdown"
     validations:
       required: false
@@ -47,7 +54,7 @@ body:
     attributes:
       label: "Notify maintainers"
       description: |
-        Please mention the people who are in the **Maintainers** list of the offending package. This is done by by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.
+        Please mention the people who are in the **Maintainers** list of the offending package. This is done by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.
       value: |2
 
 
@@ -74,7 +81,7 @@ body:
 
         ---
   - type: "textarea"
-    id: "priorisation"
+    id: "prioritisation"
     attributes:
       label: "Is this issue important to you?"
       description: |
diff --git a/.github/ISSUE_TEMPLATE/09_unreproducible_package.yml b/.github/ISSUE_TEMPLATE/09_unreproducible_package.yml
index bc3af9c4db47..1cb2b74f1125 100644
--- a/.github/ISSUE_TEMPLATE/09_unreproducible_package.yml
+++ b/.github/ISSUE_TEMPLATE/09_unreproducible_package.yml
@@ -29,6 +29,7 @@ body:
     attributes:
       label: "Nixpkgs Revision"
       description: "In which commit of Nixpkgs is this package displaying unreproducibility?"
+      placeholder: "e.g., 1234567890abcdef or nixos-unstable commit hash"
   - type: "textarea"
     id: "introduction"
     attributes:
@@ -108,6 +109,7 @@ body:
         Please copy and paste the relevant `diffoscope` log output, gathered from the steps above.
         This will be automatically formatted into a monospaced text block, so no need for backticks.
       render: "console"
+      placeholder: "Paste diffoscope output here"
   - type: "textarea"
     id: "additional-context"
     attributes:
@@ -115,11 +117,12 @@ body:
       description: "Add any other context about the problem here."
     validations:
       required: false
+  - type: "textarea"
     id: "maintainers"
     attributes:
       label: "Notify maintainers"
       description: |
-        Please mention the people who are in the **Maintainers** list of the offending package. This is done by by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.
+        Please mention the people who are in the **Maintainers** list of the offending package. This is done by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.
       value: |2
 
 
diff --git a/.github/ISSUE_TEMPLATE/config.yml b/.github/ISSUE_TEMPLATE/config.yml
new file mode 100644
index 000000000000..0086358db1eb
--- /dev/null
+++ b/.github/ISSUE_TEMPLATE/config.yml
@@ -0,0 +1 @@
+blank_issues_enabled: true
