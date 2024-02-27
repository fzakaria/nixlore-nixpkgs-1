From: "DS" <commits@sidhion.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: document publicly-known private key for darwin.linux-builder
Date: Tue, 27 Feb 2024 01:40:58 +0000
Message-ID: <291715.patch.fced1344428d@nixpkgs.nixlore.dev>
In-Reply-To: <291715@nixpkgs.nixlore.dev>
References: <291715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291715/commits/fced1344428dc341ef8b248e5b38b771feaca07a
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/packages/darwin-builder.section.md | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/doc/packages/darwin-builder.section.md b/doc/packages/darwin-builder.section.md
index bf6ef906ca5a..7ddce6c2e549 100644
--- a/doc/packages/darwin-builder.section.md
+++ b/doc/packages/darwin-builder.section.md
@@ -1,5 +1,12 @@
 # darwin.linux-builder {#sec-darwin-builder}
 
+:::{.warning}
+By default, `darwin.linux-builder` uses a publicly-known private SSH **host key** (this is different from the SSH key used by the user that connects to the builder).
+
+Given the intended use case for it (a Linux builder that runs **on the same machine**), this shouldn't be an issue.
+However, if you plan to deviate from this use case in any way (e.g. by exposing this builder to remote machines), you should understand the security implications of doing so and take any appropriate measures.
+:::
+
 `darwin.linux-builder` provides a way to bootstrap a Linux remote builder on a macOS machine.
 
 This requires macOS version 12.4 or later.
