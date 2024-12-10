From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos-option: cleanup and linting"
Date: Tue, 10 Dec 2024 13:30:14 +0000
Message-ID: <363919.patch.ba8c043270af@nixpkgs.nixlore.dev>
In-Reply-To: <363919@nixpkgs.nixlore.dev>
References: <363919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363919/commits/ba8c043270af558fdb900a970bf08d884fc637d0
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nixos-option/.clang-tidy       |  26 --
 pkgs/tools/nix/nixos-option/.envrc            |   1 -
 pkgs/tools/nix/nixos-option/shell.nix         |   7 -
 .../nix/nixos-option/src/libnix-copy-paste.cc |   7 +-
 .../nix/nixos-option/src/libnix-copy-paste.hh |   4 +-
 .../nix/nixos-option/src/nixos-option.cc      | 231 ++++++++----------
 6 files changed, 112 insertions(+), 164 deletions(-)
 delete mode 100644 pkgs/tools/nix/nixos-option/.clang-tidy
 delete mode 100644 pkgs/tools/nix/nixos-option/.envrc
 delete mode 100644 pkgs/tools/nix/nixos-option/shell.nix

diff --git a/pkgs/tools/nix/nixos-option/.clang-tidy b/pkgs/tools/nix/nixos-option/.clang-tidy
deleted file mode 100644
index ef187ed77fb5..000000000000
--- a/pkgs/tools/nix/nixos-option/.clang-tidy
+++ /dev/null
@@ -1,26 +0,0 @@
-Checks:
-- bugprone-*
-# don't find them too problematic
-- -bugprone-easily-swappable-parameters
-- performance-*
-- modernize-*
-# doesn't improve readability much in this project
-- -modernize-use-trailing-return-type
-- readability-*
-# don't find them too problematic
-- -readability-identifier-length
-- -readability-magic-numbers
-- portability-*
-- concurrency-*
-- google-*
-- -google-readability-todo
-- misc-*
-# we maybe want to address this?
-- -misc-no-recursion
-- cppcoreguidelines-*
-- -cppcoreguidelines-avoid-magic-numbers
-# We could use std::reference_wrapper, but it's not super important
-- -cppcoreguidelines-avoid-const-or-ref-data-members
-UseColor: true
-CheckOptions:
-  misc-non-private-member-variables-in-classes.IgnoreClassesWithAllMemberVariablesBeingPublic: True
diff --git a/pkgs/tools/nix/nixos-option/.envrc b/pkgs/tools/nix/nixos-option/.envrc
deleted file mode 100644
index 1d953f4bd735..000000000000
--- a/pkgs/tools/nix/nixos-option/.envrc
+++ /dev/null
@@ -1 +0,0 @@
-use nix
diff --git a/pkgs/tools/nix/nixos-option/shell.nix b/pkgs/tools/nix/nixos-option/shell.nix
deleted file mode 100644
index c779679a9b7c..000000000000
--- a/pkgs/tools/nix/nixos-option/shell.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-with import ../../../.. { };
-nixos-option.overrideAttrs (old: {
-  nativeBuildInputs = old.nativeBuildInputs ++ [
-    # hiprio so that it has a higher priority than the default unwrapped clang tools from clang if our stdenv is based on clang
-    (lib.hiPrio pkgs.buildPackages.clang-tools)
-  ];
-})
diff --git a/pkgs/tools/nix/nixos-option/src/libnix-copy-paste.cc b/pkgs/tools/nix/nixos-option/src/libnix-copy-paste.cc
index e00418eb99e0..b5ae1b495884 100644
--- a/pkgs/tools/nix/nixos-option/src/libnix-copy-paste.cc
+++ b/pkgs/tools/nix/nixos-option/src/libnix-copy-paste.cc
@@ -2,13 +2,11 @@
 // Since they are not, copy/paste them here.
 // TODO: Delete these and use the ones in the library as they become available.
 
-#include <string_view>
 #include "libnix-copy-paste.hh"
-#include <nix/print.hh>
+#include <nix/print.hh>                           // for Strings
 
-// NOLINTBEGIN
 // From nix/src/nix/repl.cc
-bool isVarName(std::string_view s)
+bool isVarName(const std::string_view & s)
 {
     if (s.size() == 0) return false;
     if (nix::isReservedKeyword(s)) return false;
@@ -22,4 +20,3 @@ bool isVarName(std::string_view s)
             return false;
     return true;
 }
-// NOLINTEND
diff --git a/pkgs/tools/nix/nixos-option/src/libnix-copy-paste.hh b/pkgs/tools/nix/nixos-option/src/libnix-copy-paste.hh
index e26e57b0ea5c..f680b4c1a718 100644
--- a/pkgs/tools/nix/nixos-option/src/libnix-copy-paste.hh
+++ b/pkgs/tools/nix/nixos-option/src/libnix-copy-paste.hh
@@ -1,5 +1,5 @@
 #pragma once
 
-#include <string_view>
+#include <nix/types.hh>
 
-bool isVarName(std::string_view s);
+bool isVarName(const std::string_view & s);
diff --git a/pkgs/tools/nix/nixos-option/src/nixos-option.cc b/pkgs/tools/nix/nixos-option/src/nixos-option.cc
index 99997afb17c1..977ea83d1973 100644
--- a/pkgs/tools/nix/nixos-option/src/nixos-option.cc
+++ b/pkgs/tools/nix/nixos-option/src/nixos-option.cc
@@ -1,40 +1,24 @@
-#include <cstddef>
-#include <cstdint>
-#include <exception>
-#include <functional>
-#include <iostream>
-#include <iterator>
-#include <optional>
-#include <span>
-#include <sstream>
-#include <string>
-#include <utility>
-#include <variant>
-#include <vector>
-
-#include <nix/args.hh>
-#include <nix/attr-path.hh>
-#include <nix/attr-set.hh>
-#include <nix/common-eval-args.hh>
-#include <nix/error.hh>
-#include <nix/eval-error.hh>
-#include <nix/eval-gc.hh>
-#include <nix/eval.hh>
-#include <nix/file-system.hh>
-#include <nix/globals.hh>
-#include <nix/nixexpr.hh>
-#include <nix/pos-idx.hh>
-#include <nix/print.hh>
-#include <nix/ref.hh>
-#include <nix/shared.hh>
-#include <nix/store-api.hh>
-#include <nix/symbol-table.hh>
-#include <nix/types.hh>
-#include <nix/value.hh>
-#include <nix/value/context.hh>
+#include <nix/args.hh>             // for argvToStrings, UsageError
+#include <nix/attr-path.hh>        // for findAlongAttrPath, parseAttrPath
+#include <nix/attr-set.hh>         // for Attr, Bindings, Bindings::iterator
+#include <nix/common-eval-args.hh> // for MixEvalArgs
+#include <nix/eval-gc.hh>          // for initGC, initNix
+#include <nix/eval-inline.hh>      // for EvalState::forceValue
+#include <nix/eval.hh>             // for EvalState, initGC, operator<<
+#include <nix/globals.hh>          // for initPlugins, Settings, settings
+#include <nix/nixexpr.hh>          // for Pos
+#include <nix/shared.hh>           // for getArg, LegacyArgs, printVersion
+#include <nix/store-api.hh>        // for openStore
+#include <nix/symbol-table.hh>     // for Symbol, SymbolTable
+#include <nix/types.hh>            // for Error, Path, Strings, PathSet
+#include <nix/util.hh>             // for absPath, baseNameOf
+#include <nix/value.hh>            // for Value, Value::(anonymous), Value:...
+#include <string>                  // for string, operator+, operator==
+#include <utility>                 // for move
 
 #include "libnix-copy-paste.hh"
 
+using nix::absPath;
 using nix::Bindings;
 using nix::Error;
 using nix::EvalError;
@@ -45,7 +29,9 @@ using nix::Strings;
 using nix::Symbol;
 using nix::nAttrs;
 using nix::ThrownError;
+using nix::tLambda;
 using nix::nString;
+using nix::UsageError;
 using nix::Value;
 
 struct Context
@@ -68,7 +54,7 @@ class Out
     class Separator
     {};
     const static Separator sep;
-    enum LinePolicy : std::uint8_t
+    enum LinePolicy
     {
         ONE_LINE,
         MULTI_LINE
@@ -80,8 +66,8 @@ class Out
     {}
     Out(const Out &) = delete;
     Out(Out &&) = default;
-    auto operator=(const Out &) -> Out & = delete;
-    auto operator=(Out &&) -> Out & = delete;
+    Out & operator=(const Out &) = delete;
+    Out & operator=(Out &&) = delete;
     ~Out() { ostream << end; }
 
   private:
@@ -90,9 +76,9 @@ class Out
     std::string end;
     LinePolicy policy;
     bool writeSinceSep;
-    template <typename T> friend auto operator<<(Out & o, T thing) -> Out &;
+    template <typename T> friend Out & operator<<(Out & o, T thing);
 
-    friend auto printValue(Context & ctx, Out & out, std::variant<Value, std::exception_ptr> maybeValue, const std::string & path) -> void;
+    friend void printValue(Context & ctx, Out & out, std::variant<Value, std::exception_ptr> maybeValue, const std::string & path);
 };
 
 template <typename T> Out & operator<<(Out & o, T thing)
@@ -142,7 +128,7 @@ bool isOption(Context & ctx, const Value & v)
         return false;
     }
     try {
-        const Value evaluatedType = evaluateValue(ctx, *actualType->value);
+        Value evaluatedType = evaluateValue(ctx, *actualType->value);
         if (evaluatedType.type() != nString) {
             return false;
         }
@@ -166,7 +152,7 @@ std::string quoteAttribute(const std::string_view & attribute)
     return buf.str();
 }
 
-std::string appendPath(const std::string & prefix, const std::string_view & suffix)
+const std::string appendPath(const std::string & prefix, const std::string_view & suffix)
 {
     if (prefix.empty()) {
         return quoteAttribute(suffix);
@@ -206,7 +192,7 @@ void recurse(const std::function<bool(const std::string & path, std::variant<Val
         if (forbiddenRecursionName(child->name, ctx.state.symbols)) {
             continue;
         }
-        const std::string_view name = ctx.state.symbols[child->name];
+        std::string_view name = ctx.state.symbols[child->name];
         recurse(f, ctx, *child->value, appendPath(path, name));
     }
 }
@@ -218,7 +204,7 @@ bool optionTypeIs(Context & ctx, Value & v, const std::string & soughtType)
         if (typeLookup == v.attrs()->end()) {
             return false;
         }
-        const Value type = evaluateValue(ctx, *typeLookup->value);
+        Value type = evaluateValue(ctx, *typeLookup->value);
         if (type.type() != nAttrs) {
             return false;
         }
@@ -226,7 +212,7 @@ bool optionTypeIs(Context & ctx, Value & v, const std::string & soughtType)
         if (nameLookup == type.attrs()->end()) {
             return false;
         }
-        const Value name = evaluateValue(ctx, *nameLookup->value);
+        Value name = evaluateValue(ctx, *nameLookup->value);
         if (name.type() != nString) {
             return false;
         }
@@ -271,7 +257,7 @@ FindAlongOptionPathRet findAlongOptionPath(Context & ctx, const std::string & pa
     for (auto i = tokens.begin(); i != tokens.end(); i++) {
         const std::string_view attr = ctx.state.symbols[*i];
         try {
-            const bool lastAttribute = std::next(i) == tokens.end();
+            bool lastAttribute = std::next(i) == tokens.end();
             v = evaluateValue(ctx, v);
             if (attr.empty()) {
                 throw OptionPathError(ctx.state, "empty attribute name");
@@ -313,8 +299,8 @@ void mapOptions(const std::function<void(const std::string & path)> & f, Context
 {
     auto root = findAlongOptionPath(ctx, path);
     recurse(
-        [&f, &ctx](const std::string & path, std::variant<Value, std::exception_ptr> v) {
-            const bool isOpt = std::holds_alternative<std::exception_ptr>(v) || isOption(ctx, std::get<Value>(v));
+        [f, &ctx](const std::string & path, std::variant<Value, std::exception_ptr> v) {
+            bool isOpt = std::holds_alternative<std::exception_ptr>(v) || isOption(ctx, std::get<Value>(v));
             if (isOpt) {
                 f(path);
             }
@@ -348,7 +334,7 @@ void mapConfigValuesInOption(
     const std::function<void(const std::string & path, std::variant<Value, std::exception_ptr> v)> & f,
     const std::string & path, Context & ctx)
 {
-    Value * option = nullptr;
+    Value * option;
     try {
         option = findAlongAttrPath(ctx.state, path, ctx.autoArgs, ctx.configRoot).first;
     } catch (Error &) {
@@ -357,7 +343,7 @@ void mapConfigValuesInOption(
     }
     recurse(
         [f, ctx](const std::string & path, std::variant<Value, std::exception_ptr> v) {
-            const bool leaf = std::holds_alternative<std::exception_ptr>(v) || std::get<Value>(v).type() != nAttrs ||
+            bool leaf = std::holds_alternative<std::exception_ptr>(v) || std::get<Value>(v).type() != nAttrs ||
                         ctx.state.isDerivation(std::get<Value>(v));
             if (!leaf) {
                 return true; // Keep digging
@@ -374,7 +360,7 @@ void describeDerivation(Context & ctx, Out & out, Value v)
 {
     // Copy-pasted from nix/src/nix/repl.cc printDerivation()  :(
     std::optional<nix::StorePath> storePath = std::nullopt;
-    if (const auto *i = v.attrs()->get(ctx.state.sDrvPath)) {
+    if (auto i = v.attrs()->get(ctx.state.sDrvPath)) {
         nix::NixStringContext context;
         storePath = ctx.state.coerceToStorePath(i->pos, *i->value, context, "while evaluating the drvPath of a derivation");
     }
@@ -385,7 +371,7 @@ void describeDerivation(Context & ctx, Out & out, Value v)
     out << "»";
 }
 
-Value parseAndEval(EvalState & state, const std::string & expression)
+Value parseAndEval(EvalState & state, const std::string & expression, const std::string & path)
 {
     Value v{};
     state.eval(state.parseExprFromString(expression, state.rootPath(".")), v);
@@ -396,19 +382,19 @@ void printValue(Context & ctx, Out & out, std::variant<Value, std::exception_ptr
 
 void printList(Context & ctx, Out & out, Value & v)
 {
-    Out listOut(out, "[", "]", static_cast<int>(v.listSize()));
-    for (auto *elem : v.listItems()) {
-        printValue(ctx, listOut, *elem, "");
+    Out listOut(out, "[", "]", v.listSize());
+    for (unsigned int n = 0; n < v.listSize(); ++n) {
+        printValue(ctx, listOut, *v.listElems()[n], "");
         listOut << Out::sep;
     }
 }
 
 void printAttrs(Context & ctx, Out & out, Value & v, const std::string & path)
 {
-    Out attrsOut(out, "{", "}", static_cast<int>(v.attrs()->size()));
+    Out attrsOut(out, "{", "}", v.attrs()->size());
     for (const auto & a : v.attrs()->lexicographicOrder(ctx.state.symbols)) {
         if (!forbiddenRecursionName(a->name, ctx.state.symbols)) {
-            const std::string_view name = ctx.state.symbols[a->name];
+            std::string_view name = ctx.state.symbols[a->name];
             attrsOut << name << " = ";
             printValue(ctx, attrsOut, *a->value, appendPath(path, name));
             attrsOut << ";" << Out::sep;
@@ -418,7 +404,7 @@ void printAttrs(Context & ctx, Out & out, Value & v, const std::string & path)
 
 void multiLineStringEscape(Out & out, const std::string_view & s)
 {
-    size_t i = 0;
+    size_t i;
     for (i = 1; i < s.size(); i++) {
         if (s[i - 1] == '$' && s[i] == '{') {
             out << "''${";
@@ -437,11 +423,11 @@ void multiLineStringEscape(Out & out, const std::string_view & s)
 
 void printMultiLineString(Out & out, const Value & v)
 {
-    const std::string_view s = v.string_view();
+    std::string_view s = v.string_view();
     Out strOut(out, "''", "''", Out::MULTI_LINE);
     std::string::size_type begin = 0;
     while (begin < s.size()) {
-        const std::string::size_type end = s.find('\n', begin);
+        std::string::size_type end = s.find('\n', begin);
         if (end == std::string::npos) {
             multiLineStringEscape(strOut, s.substr(begin, s.size() - begin));
             break;
@@ -455,7 +441,7 @@ void printMultiLineString(Out & out, const Value & v)
 void printValue(Context & ctx, Out & out, std::variant<Value, std::exception_ptr> maybeValue, const std::string & path)
 {
     try {
-        if (auto *ex = std::get_if<std::exception_ptr>(&maybeValue)) {
+        if (auto ex = std::get_if<std::exception_ptr>(&maybeValue)) {
             std::rethrow_exception(*ex);
         }
         Value v = evaluateValue(ctx, std::get<Value>(maybeValue));
@@ -496,14 +482,21 @@ void printConfigValue(Context & ctx, Out & out, const std::string & path, std::v
     out << ";\n";
 }
 
+// Replace with std::starts_with when C++20 is available
+bool starts_with(const std::string & s, const std::string & prefix)
+{
+    return s.size() >= prefix.size() &&
+           std::equal(s.begin(), std::next(s.begin(), prefix.size()), prefix.begin(), prefix.end());
+}
+
 void printRecursive(Context & ctx, Out & out, const std::string & path)
 {
     mapOptions(
         [&ctx, &out, &path](const std::string & optionPath) {
             mapConfigValuesInOption(
                 [&ctx, &out, &path](const std::string & configPath, std::variant<Value, std::exception_ptr> v) {
-                    if (configPath.starts_with(path)) {
-                        printConfigValue(ctx, out, configPath, std::move(v));
+                    if (starts_with(configPath, path)) {
+                        printConfigValue(ctx, out, configPath, v);
                     }
                 },
                 optionPath, ctx);
@@ -592,73 +585,65 @@ void printOne(Context & ctx, Out & out, const std::string & path)
 
 int main(int argc, char ** argv)
 {
-    auto args = std::span(argv, argc);
-    return nix::handleExceptions(args[0], [&]() {
-        bool recursive = false;
-        std::string path = ".";
-        std::string optionsExpr = "(import <nixpkgs/nixos> {}).options";
-        std::string configExpr = "(import <nixpkgs/nixos> {}).config";
-        std::vector<std::string> args;
-
-        struct MyArgs : nix::LegacyArgs, nix::MixEvalArgs
-        {
-            MyArgs(const MyArgs& other) = default;
-            MyArgs(MyArgs&& other) noexcept = default;
-            auto operator=(const MyArgs& other) noexcept -> MyArgs& = default;
-            auto operator=(MyArgs&& other) noexcept -> MyArgs& = default;
-            virtual ~MyArgs() = default;
-            using nix::LegacyArgs::LegacyArgs;
-        };
-
-        MyArgs myArgs(std::string(nix::baseNameOf(args[0])), [&](Strings::iterator & arg, const Strings::iterator & end) {
-            if (*arg == "--help") {
-                nix::showManPage("nixos-option");
-            } else if (*arg == "--version") {
-                nix::printVersion("nixos-option");
-            } else if (*arg == "-r" || *arg == "--recursive") {
-                recursive = true;
-            } else if (*arg == "--path") {
-                path = nix::getArg(*arg, arg, end);
-            } else if (*arg == "--options_expr") {
-                optionsExpr = nix::getArg(*arg, arg, end);
-            } else if (*arg == "--config_expr") {
-                configExpr = nix::getArg(*arg, arg, end);
-            } else if (!arg->empty() && arg->at(0) == '-') {
-                return false;
-            } else {
-                args.push_back(*arg);
-            }
-            return true;
-        });
+    bool recursive = false;
+    std::string path = ".";
+    std::string optionsExpr = "(import <nixpkgs/nixos> {}).options";
+    std::string configExpr = "(import <nixpkgs/nixos> {}).config";
+    std::vector<std::string> args;
 
-        myArgs.parseCmdline(nix::argvToStrings(argc, argv));
+    struct MyArgs : nix::LegacyArgs, nix::MixEvalArgs
+    {
+        using nix::LegacyArgs::LegacyArgs;
+    };
 
-        nix::initNix();
-        nix::initGC();
-        nix::settings.readOnlyMode = true;
-        auto store = nix::openStore();
+    MyArgs myArgs(std::string(nix::baseNameOf(argv[0])), [&](Strings::iterator & arg, const Strings::iterator & end) {
+        if (*arg == "--help") {
+            nix::showManPage("nixos-option");
+        } else if (*arg == "--version") {
+            nix::printVersion("nixos-option");
+        } else if (*arg == "-r" || *arg == "--recursive") {
+            recursive = true;
+        } else if (*arg == "--path") {
+            path = nix::getArg(*arg, arg, end);
+        } else if (*arg == "--options_expr") {
+            optionsExpr = nix::getArg(*arg, arg, end);
+        } else if (*arg == "--config_expr") {
+            configExpr = nix::getArg(*arg, arg, end);
+        } else if (!arg->empty() && arg->at(0) == '-') {
+            return false;
+        } else {
+            args.push_back(*arg);
+        }
+        return true;
+    });
 
-        auto evalStore = myArgs.evalStoreUrl ? nix::openStore(*myArgs.evalStoreUrl)
-                                             : nix::openStore();
-        auto state = nix::make_ref<nix::EvalState>(
-            myArgs.lookupPath, evalStore, nix::fetchSettings, nix::evalSettings);
+    myArgs.parseCmdline(nix::argvToStrings(argc, argv));
 
-        const Value optionsRoot = parseAndEval(*state, optionsExpr);
-        const Value configRoot = parseAndEval(*state, configExpr);
+    nix::initNix();
+    nix::initGC();
+    nix::settings.readOnlyMode = true;
+    auto store = nix::openStore();
 
-        Context ctx{*state, *myArgs.getAutoArgs(*state), optionsRoot, configRoot};
-        Out out(std::cout);
+    auto evalStore = myArgs.evalStoreUrl ? nix::openStore(*myArgs.evalStoreUrl)
+                                       : nix::openStore();
+    auto state = nix::make_ref<nix::EvalState>(
+        myArgs.lookupPath, evalStore, nix::fetchSettings, nix::evalSettings);
 
-        auto print = recursive ? printRecursive : printOne;
-        if (args.empty()) {
-            print(ctx, out, "");
-        }
-        for (const auto & arg : args) {
-            print(ctx, out, arg);
-        }
+    Value optionsRoot = parseAndEval(*state, optionsExpr, path);
+    Value configRoot = parseAndEval(*state, configExpr, path);
 
-        ctx.state.maybePrintStats();
+    Context ctx{*state, *myArgs.getAutoArgs(*state), optionsRoot, configRoot};
+    Out out(std::cout);
 
-        return 0;
-    });
+    auto print = recursive ? printRecursive : printOne;
+    if (args.empty()) {
+        print(ctx, out, "");
+    }
+    for (const auto & arg : args) {
+        print(ctx, out, arg);
+    }
+
+    ctx.state.maybePrintStats();
+
+    return 0;
 }
