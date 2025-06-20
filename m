From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] fluffychat: 1.26.1 -> 1.27.0
Date: Fri, 20 Jun 2025 13:58:55 +0000
Message-ID: <417793.c2991747292@nixpkgs.nixlore.dev>
In-Reply-To: <417793@nixpkgs.nixlore.dev>
References: <417793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417793#issuecomment-2991747292
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this does not build:
```
$ NIXPKGS_ALLOW_INSECURE=1 nix build --impure github:nixos/nixpkgs?rev=c43a69b3593edfe8a54c1f966ea1ad37387d5d61#fluffychat
error: builder for '/nix/store/8z34zrn95gjldn4n61486xnl2zvgynxy-fluffychat-linux-1.27.0.drv' failed with exit code 1;
       last 25 log lines:
       >            #3      BuildLinuxCommand.runCommand (package:flutter_tools/src/commands/build_linux.dart:90:5)
       >            <asynchronous suspension>
       >            #4      FlutterCommand.run.<anonymous closure> (package:flutter_tools/src/runner/flutter_command.dart:1551:27)
       >            <asynchronous suspension>
       >            #5      AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:154:19)
       >            <asynchronous suspension>
       >            #6      CommandRunner.runCommand (package:args/command_runner.dart:212:13)
       >            <asynchronous suspension>
       >            #7      FlutterCommandRunner.runCommand.<anonymous closure> (package:flutter_tools/src/runner/flutter_command_runner.dart:490:9)
       >            <asynchronous suspension>
       >            #8      AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:154:19)
       >            <asynchronous suspension>
       >            #9      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:431:5)
       >            <asynchronous suspension>
       >            #10     run.<anonymous closure>.<anonymous closure> (package:flutter_tools/runner.dart:98:11)
       >            <asynchronous suspension>
       >            #11     AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:154:19)
       >            <asynchronous suspension>
       >            #12     main (package:flutter_tools/executable.dart:102:3)
       >            <asynchronous suspension>
       >            
       >            
       > [        ] Running 1 shutdown hook
       > [   +1 ms] Shutdown hooks complete
       > [   +2 ms] exiting with code 1
       For full logs, run:
         nix log /nix/store/8z34zrn95gjldn4n61486xnl2zvgynxy-fluffychat-linux-1.27.0.drv
```
