From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/workflows: build the nixos manual also when doc/ changed
Date: Wed, 19 Feb 2025 10:34:12 +0000
Message-ID: <383333.patch.707565040ac4@nixpkgs.nixlore.dev>
In-Reply-To: <383333@nixpkgs.nixlore.dev>
References: <383333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383333/commits/707565040ac4d01663a538c3074881e7c65803c6
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We import things like the nixpkgs release notes, and the css and js
files from doc/ into nixos/doc/, so building the nixos manual whenever
doc/ was modified, avoids failures reaching master.
---
 .github/workflows/manual-nixos-v2.yml | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/.github/workflows/manual-nixos-v2.yml b/.github/workflows/manual-nixos-v2.yml
index c83d53e8a51a..687dc6eaf64e 100644
--- a/.github/workflows/manual-nixos-v2.yml
+++ b/.github/workflows/manual-nixos-v2.yml
@@ -5,7 +5,11 @@ on:
     branches:
       - master
     paths:
-      - 'nixos/**'
+      - "nixos/**"
+      # Also build when the nixpkgs doc changed, since we take things like
+      # the release notes and some css and js files from there.
+      # See nixos/doc/manual/default.nix
+      - "doc/**"
 
 permissions: {}
 
