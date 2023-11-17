From: "Dave Aitken" <dave.aitken@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] allow `ghs_` prefixed github auth tokens
Date: Fri, 17 Nov 2023 11:09:47 +0000
Message-ID: <268091.patch.546c4a0de24c@nixpkgs.nixlore.dev>
In-Reply-To: <268091@nixpkgs.nixlore.dev>
References: <268091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268091/commits/546c4a0de24c11d84bbe9f498b394a8f8a30cbd6
X-GitHub-Login: actionshrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/github-runner/service.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner/service.nix b/nixos/modules/services/continuous-integration/github-runner/service.nix
index 535df7f68e07..dc08b7b33676 100644
--- a/nixos/modules/services/continuous-integration/github-runner/service.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/service.nix
@@ -145,7 +145,7 @@ in
               # If the token file contains a PAT (i.e., it starts with "ghp_" or "github_pat_"), we have to use the --pat option,
               # if it is not a PAT, we assume it contains a registration token and use the --token option
               token=$(<"${newConfigTokenPath}")
-              if [[ "$token" =~ ^ghp_* ]] || [[ "$token" =~ ^github_pat_* ]]; then
+              if [[ "$token" =~ ^ghp_* ]] || [[ "$token" =~ ^ghs_* ]] || [[ "$token" =~ ^github_pat_* ]]; then
                 args+=(--pat "$token")
               else
                 args+=(--token "$token")
