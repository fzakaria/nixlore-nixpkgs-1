From: "Joschua Kesper" <jokesper@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib.modules: Fix conditional imports if `mkIf` is at top-level.
Date: Thu, 17 Apr 2025 17:30:57 +0000
Message-ID: <399527.patch.658b5ca6d099@nixpkgs.nixlore.dev>
In-Reply-To: <399527@nixpkgs.nixlore.dev>
References: <399527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399527/commits/658b5ca6d099bcf0b000902e893d10c415dea81f
X-GitHub-Login: jokesper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically conditional imports are already implemented,
since you could write modules inline into `imports`.

I.e. code like:

  {
    imports = [
      (lib.mkIf some-condition some-module-config)
    ];
  }

was already allowed. Just not paths instead of `some-module-config`.

Furthermore the new implementation also allows
any other option and just includes them unconditionally.
In practice this means that meta information, option definitions and
disabledModules are always included.
It could be argued that this is unintuitiv, but the extra
cost of implementing this "correctly" (including nested `mkIf`s)
and the problem of effectivly turning of those features
in submodules as well is an even bigger negative,
so this is the solution I went with.

Additionally, since we don't force the config values
into a `config`, having a `lib.mkIf ... { config = ...; }`
also works just fine.
---
 lib/modules.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 7134e4b9ebdf..19d260f2337d 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -381,7 +381,20 @@ let
           if m._type or "module" == "module" then
             unifyModuleSyntax fallbackFile fallbackKey m
           else if m._type == "if" || m._type == "override" then
-            loadModule args fallbackFile fallbackKey { config = m; }
+            let
+              inner = loadModule args fallbackFile fallbackKey m.content;
+            in
+            inner
+            // {
+              # We only push down into `imports` and `config`.
+              # It doesn't make any sense for the others.
+              imports = m // {
+                content = inner.imports;
+              };
+              config = m // {
+                content = inner.config;
+              };
+            }
           else
             throw (
               messages.not_a_module {
