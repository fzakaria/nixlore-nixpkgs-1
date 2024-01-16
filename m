From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci: avoid double-quoting files
Date: Tue, 16 Jan 2024 17:43:18 +0000
Message-ID: <281367.patch.ef0b1e8f4eb1@nixpkgs.nixlore.dev>
In-Reply-To: <281367@nixpkgs.nixlore.dev>
References: <281367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281367/commits/ef0b1e8f4eb11977e032578a647d979512cb66c0
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jq emits quoted strings, unless asked for raw output.
---
 .github/workflows/nix-parse.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/nix-parse.yml b/.github/workflows/nix-parse.yml
index 36560ae22558..10fbc7455a4f 100644
--- a/.github/workflows/nix-parse.yml
+++ b/.github/workflows/nix-parse.yml
@@ -19,7 +19,7 @@ jobs:
       run: |
         gh api \
           repos/NixOS/nixpkgs/pulls/${{github.event.number}}/files --paginate \
-          | jq '.[] | select(.status != "removed" and (.filename | endswith(".nix"))) | .filename' \
+          | jq --raw-output '.[] | select(.status != "removed" and (.filename | endswith(".nix"))) | .filename' \
           > "$HOME/changed_files"
         if [[ -s "$HOME/changed_files" ]]; then
           echo "CHANGED_FILES=$HOME/changed_files" > "$GITHUB_ENV"
