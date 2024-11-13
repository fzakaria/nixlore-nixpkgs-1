From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] nixos-option: don't throw errors in main
Date: Wed, 13 Nov 2024 20:35:27 +0000
Message-ID: <355748.patch.2cfcb6f44242@nixpkgs.nixlore.dev>
In-Reply-To: <355748@nixpkgs.nixlore.dev>
References: <355748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355748/commits/2cfcb6f44242c7789d481b57351ca5f9c2dc9b28
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://clang.llvm.org/extra/clang-tidy/checks/bugprone/exception-escape.html
---
 .../nix/nixos-option/src/nixos-option.cc      | 108 +++++++++---------
 1 file changed, 55 insertions(+), 53 deletions(-)

diff --git a/pkgs/tools/nix/nixos-option/src/nixos-option.cc b/pkgs/tools/nix/nixos-option/src/nixos-option.cc
index 6361a6d414a7..0c8a0be72329 100644
--- a/pkgs/tools/nix/nixos-option/src/nixos-option.cc
+++ b/pkgs/tools/nix/nixos-option/src/nixos-option.cc
@@ -593,65 +593,67 @@ void printOne(Context & ctx, Out & out, const std::string & path)
 
 int main(int argc, char ** argv)
 {
-    bool recursive = false;
-    std::string path = ".";
-    std::string optionsExpr = "(import <nixpkgs/nixos> {}).options";
-    std::string configExpr = "(import <nixpkgs/nixos> {}).config";
-    std::vector<std::string> args;
-
-    struct MyArgs : nix::LegacyArgs, nix::MixEvalArgs
-    {
-        using nix::LegacyArgs::LegacyArgs;
-    };
-
-    MyArgs myArgs(std::string(nix::baseNameOf(argv[0])), [&](Strings::iterator & arg, const Strings::iterator & end) {
-        if (*arg == "--help") {
-            nix::showManPage("nixos-option");
-        } else if (*arg == "--version") {
-            nix::printVersion("nixos-option");
-        } else if (*arg == "-r" || *arg == "--recursive") {
-            recursive = true;
-        } else if (*arg == "--path") {
-            path = nix::getArg(*arg, arg, end);
-        } else if (*arg == "--options_expr") {
-            optionsExpr = nix::getArg(*arg, arg, end);
-        } else if (*arg == "--config_expr") {
-            configExpr = nix::getArg(*arg, arg, end);
-        } else if (!arg->empty() && arg->at(0) == '-') {
-            return false;
-        } else {
-            args.push_back(*arg);
-        }
-        return true;
-    });
+    return nix::handleExceptions(argv[0], [&]() {
+        bool recursive = false;
+        std::string path = ".";
+        std::string optionsExpr = "(import <nixpkgs/nixos> {}).options";
+        std::string configExpr = "(import <nixpkgs/nixos> {}).config";
+        std::vector<std::string> args;
+
+        struct MyArgs : nix::LegacyArgs, nix::MixEvalArgs
+        {
+            using nix::LegacyArgs::LegacyArgs;
+        };
+
+        MyArgs myArgs(std::string(nix::baseNameOf(argv[0])), [&](Strings::iterator & arg, const Strings::iterator & end) {
+            if (*arg == "--help") {
+                nix::showManPage("nixos-option");
+            } else if (*arg == "--version") {
+                nix::printVersion("nixos-option");
+            } else if (*arg == "-r" || *arg == "--recursive") {
+                recursive = true;
+            } else if (*arg == "--path") {
+                path = nix::getArg(*arg, arg, end);
+            } else if (*arg == "--options_expr") {
+                optionsExpr = nix::getArg(*arg, arg, end);
+            } else if (*arg == "--config_expr") {
+                configExpr = nix::getArg(*arg, arg, end);
+            } else if (!arg->empty() && arg->at(0) == '-') {
+                return false;
+            } else {
+                args.push_back(*arg);
+            }
+            return true;
+        });
 
-    myArgs.parseCmdline(nix::argvToStrings(argc, argv));
+        myArgs.parseCmdline(nix::argvToStrings(argc, argv));
 
-    nix::initNix();
-    nix::initGC();
-    nix::settings.readOnlyMode = true;
-    auto store = nix::openStore();
+        nix::initNix();
+        nix::initGC();
+        nix::settings.readOnlyMode = true;
+        auto store = nix::openStore();
 
-    auto evalStore = myArgs.evalStoreUrl ? nix::openStore(*myArgs.evalStoreUrl)
-                                       : nix::openStore();
-    auto state = nix::make_ref<nix::EvalState>(
-        myArgs.lookupPath, evalStore, nix::fetchSettings, nix::evalSettings);
+        auto evalStore = myArgs.evalStoreUrl ? nix::openStore(*myArgs.evalStoreUrl)
+                                             : nix::openStore();
+        auto state = nix::make_ref<nix::EvalState>(
+            myArgs.lookupPath, evalStore, nix::fetchSettings, nix::evalSettings);
 
-    Value optionsRoot = parseAndEval(*state, optionsExpr, path);
-    Value configRoot = parseAndEval(*state, configExpr, path);
+        Value optionsRoot = parseAndEval(*state, optionsExpr, path);
+        Value configRoot = parseAndEval(*state, configExpr, path);
 
-    Context ctx{*state, *myArgs.getAutoArgs(*state), optionsRoot, configRoot};
-    Out out(std::cout);
+        Context ctx{*state, *myArgs.getAutoArgs(*state), optionsRoot, configRoot};
+        Out out(std::cout);
 
-    auto print = recursive ? printRecursive : printOne;
-    if (args.empty()) {
-        print(ctx, out, "");
-    }
-    for (const auto & arg : args) {
-        print(ctx, out, arg);
-    }
+        auto print = recursive ? printRecursive : printOne;
+        if (args.empty()) {
+            print(ctx, out, "");
+        }
+        for (const auto & arg : args) {
+            print(ctx, out, arg);
+        }
 
-    ctx.state.maybePrintStats();
+        ctx.state.maybePrintStats();
 
-    return 0;
+        return 0;
+    });
 }
