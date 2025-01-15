From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ci: Show example nixfmt command prominently
Date: Wed, 15 Jan 2025 05:56:35 +0000
Message-ID: <373939.patch.3895dfe2cfb0@nixpkgs.nixlore.dev>
In-Reply-To: <373939@nixpkgs.nixlore.dev>
References: <373939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373939/commits/3895dfe2cfb013a1bbe5896e4541f29ed81445dc
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
