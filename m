From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shell.nix: include gh in the default shell
Date: Mon, 24 Mar 2025 19:12:36 +0000
Message-ID: <392828.patch.463650fe4b52@nixpkgs.nixlore.dev>
In-Reply-To: <392828@nixpkgs.nixlore.dev>
References: <392828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392828/commits/463650fe4b52c42e50474d8e8ab32421174d0c5a
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub's CLI is now used by nixpkgs-review to fetch Nixpkgs evaluation
results from GitHub Actions. Including it in the default shell will
allow all contributors to easily log-in to GitHub when nixpkgs-review
tries to fetch evaluation results.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 shell.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/shell.nix b/shell.nix
index ecb444e75ec0..d8235f187559 100644
--- a/shell.nix
+++ b/shell.nix
@@ -35,5 +35,8 @@ curPkgs
     # Helper to review Nixpkgs PRs
     # See CONTRIBUTING.md
     nixpkgs-review
+    # Command-line utility for working with GitHub
+    # Used by nixpkgs-review to fetch eval results
+    gh
   ];
 }
