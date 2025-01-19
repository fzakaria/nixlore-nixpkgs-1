From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ci: Show example nixfmt command prominently
Date: Sun, 19 Jan 2025 09:49:15 +0000
Message-ID: <374991.patch.949185c80eb7@nixpkgs.nixlore.dev>
In-Reply-To: <374991@nixpkgs.nixlore.dev>
References: <374991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374991/commits/949185c80eb76c301d236473b9e9a0e748771a7c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3895dfe2cfb013a1bbe5896e4541f29ed81445dc)
---
 .github/workflows/check-nix-format.yml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.github/workflows/check-nix-format.yml b/.github/workflows/check-nix-format.yml
index a70e132dc459..b99893556ea5 100644
--- a/.github/workflows/check-nix-format.yml
+++ b/.github/workflows/check-nix-format.yml
@@ -91,7 +91,9 @@ jobs:
           if (( "${#unformattedFiles[@]}" > 0 )); then
             echo "Some new/changed Nix files are not properly formatted"
             echo "Please format them using the Nixpkgs-specific \`nixfmt\` by going to the Nixpkgs root directory, running \`nix-shell\`, then:"
+            echo
             echo "nixfmt ${unformattedFiles[*]@Q}"
+            echo
             echo "Make sure your branch is up to date with master, rebase if not."
             echo "If you're having trouble, please ping @NixOS/nix-formatting"
             exit 1
