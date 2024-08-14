From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/README.md: relax the requirement of providing option defaults
Date: Wed, 14 Aug 2024 01:51:36 +0000
Message-ID: <334509.patch.959155e56a6c@nixpkgs.nixlore.dev>
In-Reply-To: <334509@nixpkgs.nixlore.dev>
References: <334509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334509/commits/959155e56a6c826bddfe77be03b946e87a7a2989
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we enforce the requirement of option defaults to the extreme, then we end up with silly sentinel values, a bunch of nullable types, and assertions checking for sentinel values.
---
 nixos/README.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/README.md b/nixos/README.md
index 5f751e10e20a..1cdf95a231a3 100644
--- a/nixos/README.md
+++ b/nixos/README.md
@@ -83,6 +83,9 @@ Reviewing process:
 - Ensure that the introduced options are correct.
   - Type should be appropriate (string related types differs in their merging capabilities, `loaOf` and `string` types are deprecated).
   - Description, default and example should be provided.
+    - Defaults may only be omitted if both:
+      1. The user is required to set the default in order to properly use the service.
+      2. The lack of a default does not break evaluation when the module is not enabled.
 - Ensure that module `meta` field is present
   - Maintainers should be declared in `meta.maintainers`.
   - Module documentation should be declared with `meta.doc`.
