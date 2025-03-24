From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] CI: fix nixos manual should rebuild on 'lib/**' changes
Date: Mon, 24 Mar 2025 14:25:00 +0000
Message-ID: <392722.patch.abb0983ee988@nixpkgs.nixlore.dev>
In-Reply-To: <392722@nixpkgs.nixlore.dev>
References: <392722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392722/commits/abb0983ee9883691cbefe0c40031453dacc4be2c
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d6c908b2c517919e97d4592197a8be1674ef293b)
---
 .github/workflows/manual-nixos-v2.yml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.github/workflows/manual-nixos-v2.yml b/.github/workflows/manual-nixos-v2.yml
index d9687774da19..362a73e4bb57 100644
--- a/.github/workflows/manual-nixos-v2.yml
+++ b/.github/workflows/manual-nixos-v2.yml
@@ -10,6 +10,9 @@ on:
       # the release notes and some css and js files from there.
       # See nixos/doc/manual/default.nix
       - "doc/**"
+      # Build when something in lib changes
+      # Since the lib functions are used to 'massage' the options before producing the manual
+      - "lib/**"
 
 permissions: {}
 
