From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers/scripts/kde: fix for nixfmt style
Date: Fri, 20 Sep 2024 05:55:15 +0000
Message-ID: <343189.patch.a78ad9a8eeb3@nixpkgs.nixlore.dev>
In-Reply-To: <343189@nixpkgs.nixlore.dev>
References: <343189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343189/commits/a78ad9a8eeb319a8706b0d62482f330ae1507047
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/kde/generate-sources.py | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/maintainers/scripts/kde/generate-sources.py b/maintainers/scripts/kde/generate-sources.py
index a5a5fbfd7223..e107e00fb71d 100755
--- a/maintainers/scripts/kde/generate-sources.py
+++ b/maintainers/scripts/kde/generate-sources.py
@@ -16,7 +16,7 @@ import utils
 
 
 LEAF_TEMPLATE = jinja2.Template('''
-{mkKdeDerivation}:
+{ mkKdeDerivation }:
 mkKdeDerivation {
   pname = "{{ pname }}";
 }
@@ -25,7 +25,7 @@ mkKdeDerivation {
 ROOT_TEMPLATE = jinja2.Template('''
 {callPackage}: {
   {%- for p in packages %}
-  {{ p }} = callPackage ./{{ p }} {};
+  {{ p }} = callPackage ./{{ p }} { };
   {%- endfor %}
 }
 '''.strip());
