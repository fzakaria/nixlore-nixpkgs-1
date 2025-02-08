From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-runner: 1.6.1 -> 1.7.0
Date: Sat, 08 Feb 2025 16:43:28 +0000
Message-ID: <379081.c2645836213@nixpkgs.nixlore.dev>
In-Reply-To: <379081@nixpkgs.nixlore.dev>
References: <379081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379081#issuecomment-2645836213
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I tryied to run this command

```sh
nix-review pr 379081
```

But the build failed

```sh
nix log /nix/store/9g9x6nfba3l5mp7w94xnfl4qinyvq1fc-vscode-runner-1.7.0.drv
```

```txt
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/kq7kabw5lbxj08571xdb532s153hzxiq-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Executing dartConfigHook
Setting up SDK
Installing dependencies
Finished dartConfigHook
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing dartBuildHook
Error: Couldn't resolve the package 'xdg_desktop_portal' in 'package:xdg_desktop_portal/xdg_desktop_portal.dart'.
lib/logs/logging_manager.dart:51:27: Error: Undefined name 'DateTimeFormat'.
dateTimeFormat: DateTimeFormat.dateAndTime,
^^^^^^^^^^^^^^
lib/logs/logging_manager.dart:51:11: Error: No named parameter with the name 'dateTimeFormat'.
dateTimeFormat: DateTimeFormat.dateAndTime,
^^^^^^^^^^^^^^
/nix/store/kh4ii4b2x5l2brf9gjfd9zgsp3m2jva8-pub-logger-2.2.0/lib/src/printers/pretty_printer.dart:187:3: Context: Found this candidate, but the arguments don't match.
PrettyPrinter({
^^^^^^^^^^^^^
lib/notifications.dart:1:8: Error: Not found: 'package:xdg_desktop_portal/xdg_desktop_portal.dart'
import 'package:xdg_desktop_portal/xdg_desktop_portal.dart';
^
lib/notifications.dart:11:18: Error: Method not found: 'XdgDesktopPortalClient'.
final client = XdgDesktopPortalClient();
^^^^^^^^^^^^^^^^^^^^^^
lib/notifications.dart:22:15: Error: Undefined name 'XdgNotificationPriority'.
priority: XdgNotificationPriority.urgent,
^^^^^^^^^^^^^^^^^^^^^^^
Error: AOT compilation failed
Bad state: Generating AOT kernel dill failed!
```

Does the build work on your machine ?

Why the PR is a draft ?

How can i help ?
