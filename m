From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci: Only check nix files when any nix file changed
Date: Tue, 09 Jan 2024 20:05:03 +0000
Message-ID: <279892.patch.d722b456e808@nixpkgs.nixlore.dev>
In-Reply-To: <279892@nixpkgs.nixlore.dev>
References: <279892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279892/commits/d722b456e808e463d0bfdfe11dd9497511ef23c3
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/nix-parse.yml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/.github/workflows/nix-parse.yml b/.github/workflows/nix-parse.yml
index 8b2ef0b8da49..36560ae22558 100644
--- a/.github/workflows/nix-parse.yml
+++ b/.github/workflows/nix-parse.yml
@@ -21,10 +21,14 @@ jobs:
           repos/NixOS/nixpkgs/pulls/${{github.event.number}}/files --paginate \
           | jq '.[] | select(.status != "removed" and (.filename | endswith(".nix"))) | .filename' \
           > "$HOME/changed_files"
+        if [[ -s "$HOME/changed_files" ]]; then
+          echo "CHANGED_FILES=$HOME/changed_files" > "$GITHUB_ENV"
+        fi
     - uses: actions/checkout@b4ffde65f46336ab88eb53be808477a3936bae11 # v4.1.1
       with:
         # pull_request_target checks out the base branch by default
         ref: refs/pull/${{ github.event.pull_request.number }}/merge
+      if: ${{ env.CHANGED_FILES && env.CHANGED_FILES != '' }}
     - uses: cachix/install-nix-action@7ac1ec25491415c381d9b62f0657c7a028df52a7 # v24
     - name: Parse all changed or added nix files
       run: |
@@ -33,3 +37,4 @@ jobs:
           out="$(nix-instantiate --parse "$file")" || { echo "$out" && ret=1; }
         done < "$HOME/changed_files"
         exit "$ret"
+      if: ${{ env.CHANGED_FILES && env.CHANGED_FILES != '' }}
