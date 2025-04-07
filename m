From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace `rev` with `tag`
Date: Mon, 07 Apr 2025 15:23:16 +0000
Message-ID: <396749.r2747241106@nixpkgs.nixlore.dev>
In-Reply-To: <396749@nixpkgs.nixlore.dev>
References: <396749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396749#pullrequestreview-2747241106
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Current magic grep output:
```diff
From 65a333600d5c88a98d674f637d092807cfc12253 Mon Sep 17 00:00:00 2001
From: Pol Dellaiera <pol.dellaiera@protonmail.com>
Date: Mon, 7 Apr 2025 08:23:42 +0200
Subject: [PATCH] treewide: replace `rev` with `tag`


+  rev = version;
-      # rev = version;
+      # tag = version;
-      -e 's/^REVISION ?=.*/REVISION = ${src.rev}/' \
+      -e 's/^REVISION ?=.*/REVISION = ${src.tag}/' \
-      -e 's/^GIT_COMMIT ?=.*/GIT_COMMIT = ${src.rev}/' \
+      -e 's/^GIT_COMMIT ?=.*/GIT_COMMIT = ${src.tag}/' \
-    # rev = "v${version}";
+    # tag = "v${version}";
```
These look fine, so my assumption is this PR isn't hiding something malicious (at least from a glance) and pretty sure this is correct too.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
