From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.drkonqi: fix overzealous replacement
Date: Sat, 21 Dec 2024 07:24:34 +0000
Message-ID: <367035.patch.6a590ecb44a5@nixpkgs.nixlore.dev>
In-Reply-To: <367035@nixpkgs.nixlore.dev>
References: <367035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367035/commits/6a590ecb44a59ffc2e3f807ba90876f7c2720ce4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went full find and replace. Never go full find and replace.
---
 pkgs/kde/plasma/drkonqi/gdb-path.patch | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/kde/plasma/drkonqi/gdb-path.patch b/pkgs/kde/plasma/drkonqi/gdb-path.patch
index c4bf303e7ee7..620a0c9ce9d1 100644
--- a/pkgs/kde/plasma/drkonqi/gdb-path.patch
+++ b/pkgs/kde/plasma/drkonqi/gdb-path.patch
@@ -1,8 +1,8 @@
 diff --git a/src/debugger.cpp b/src/debugger.cpp
-index 946bdd12..afb69e35 100644
+index 946bdd12..5c24b371 100644
 --- a/src/debugger.cpp
 +++ b/src/debugger.cpp
-@@ -36,15 +36,15 @@ QList<Debugger> Debugger::availableInternalDebuggers(const QString &backend)
+@@ -36,12 +36,12 @@ QList<Debugger> Debugger::availableInternalDebuggers(const QString &backend)
          result.push_back(std::make_shared<Data>(
              Data{.displayName = i18nc("@label the debugger called GDB", "GDB"),
                   .codeName = u"gdb"_s,
@@ -17,12 +17,8 @@ index 946bdd12..afb69e35 100644
 +                                     u"@gdb@ -nw -n -batch --init-eval-command='set debuginfod enabled on' -x %preamblefile -x %tempfile -p %pid %execpath"_s,
                                   .backtraceBatchCommands = u"thread\nthread apply all bt"_s,
                                   .preambleCommands = expandCommand(
--                                     u"gdb"_s,
-+                                     u"@gdb@"_s,
-                                      u"set width 200\nset backtrace limit 128\nsource %drkonqi_datadir/python/gdb_preamble/preamble.py\npy print_preamble()"_s),
-                                  .execInputFile = {}}}));
- 
-@@ -63,15 +63,15 @@ QList<Debugger> Debugger::availableInternalDebuggers(const QString &backend)
+                                      u"gdb"_s,
+@@ -63,12 +63,12 @@ QList<Debugger> Debugger::availableInternalDebuggers(const QString &backend)
              Data{
                  .displayName = i18nc("@label the debugger called GDB", "GDB"),
                  .codeName = u"gdb"_s,
@@ -37,8 +33,4 @@ index 946bdd12..afb69e35 100644
 +                        u"@gdb@ --nw --nx --batch --init-eval-command='set debuginfod enabled on' --command=%preamblefile --command=%tempfile --core=%corefile %execpath"_s,
                      .backtraceBatchCommands = u"thread\nthread apply all bt"_s,
                      .preambleCommands = expandCommand(
--                        u"gdb"_s,
-+                        u"@gdb@"_s,
-                         u"set width 200\nset backtrace limit 128\nsource %drkonqi_datadir/python/gdb_preamble/preamble.py\npy print_preamble()"_s),
-                     .execInputFile = {}}}));
-     }
+                         u"gdb"_s,
