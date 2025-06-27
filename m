From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] workflows/labels: retry on transient API failures
Date: Fri, 27 Jun 2025 07:19:28 +0000
Message-ID: <420455.patch.181802791664@nixpkgs.nixlore.dev>
In-Reply-To: <420455@nixpkgs.nixlore.dev>
References: <420455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420455/commits/181802791664a7540b2e008a9daa2f8923842a96
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the labels job fails a few times each day with network
failures. Retrying the requests should help.
---
 .github/workflows/labels.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
index c92a9ac8da9a..d84f49b5895c 100644
--- a/.github/workflows/labels.yml
+++ b/.github/workflows/labels.yml
@@ -65,6 +65,7 @@ jobs:
         uses: actions/github-script@60a0d83039c74a4aee543508d2ffcb1c3799cdea # v7.0.1
         with:
           github-token: ${{ steps.app-token.outputs.token || github.token }}
+          retries: 3
           script: |
             const Bottleneck = require('bottleneck')
             const path = require('node:path')
