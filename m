From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awsebcli: disable tests that fails on hydra
Date: Sat, 26 Apr 2025 21:31:37 +0000
Message-ID: <402139.patch.4c551df55e56@nixpkgs.nixlore.dev>
In-Reply-To: <402139@nixpkgs.nixlore.dev>
References: <402139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402139/commits/4c551df55e568aeb38b4c307e48579c293638505
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awsebcli/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/aw/awsebcli/package.nix b/pkgs/by-name/aw/awsebcli/package.nix
index bda6bc7941f3..be5509883db8 100644
--- a/pkgs/by-name/aw/awsebcli/package.nix
+++ b/pkgs/by-name/aw/awsebcli/package.nix
@@ -85,6 +85,10 @@ python.pkgs.buildPythonApplication rec {
 
     # AssertionError: Expected 'echo' to be called once. Called 2 times
     "test_multiple_modules__one_or_more_of_the_specified_modules_lacks_an_env_yaml"
+
+    # fails on hydra only on aarch64-linux
+    # ebcli.objects.exceptions.CredentialsError: Operation Denied. You appear to have no credentials
+    "test_aws_eb_profile_environment_variable_found__profile_exists_in_credentials_file"
   ];
 
   meta = with lib; {
