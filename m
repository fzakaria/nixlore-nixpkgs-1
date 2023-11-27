From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] workflows/check-by-name: Set 10 minute timeout
Date: Mon, 27 Nov 2023 21:51:12 +0000
Message-ID: <270496.patch.5e0644896dce@nixpkgs.nixlore.dev>
In-Reply-To: <270496@nixpkgs.nixlore.dev>
References: <270496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270496/commits/5e0644896dce54c876df00c69fc824e3614fe61c
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Cole Helbling <cole.e.helbling@outlook.com>
---
 .github/workflows/check-by-name.yml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.github/workflows/check-by-name.yml b/.github/workflows/check-by-name.yml
index cc9b51b13874..087ee5714590 100644
--- a/.github/workflows/check-by-name.yml
+++ b/.github/workflows/check-by-name.yml
@@ -16,6 +16,9 @@ jobs:
     # This is x86_64-linux, for which the tool is always prebuilt on the nixos-* channels,
     # as specified in nixos/release-combined.nix
     runs-on: ubuntu-latest
+    # This should take 1 minute at most, but let's be generous.
+    # The default of 6 hours is definitely too long
+    timeout-minutes: 10
     steps:
       - name: Resolving the merge commit
         env:
