From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unityhub: drop 2019 support to fix build, 3.12.1 -> 3.13.1
Date: Wed, 30 Jul 2025 19:39:14 +0000
Message-ID: <422785.c3137600225@nixpkgs.nixlore.dev>
In-Reply-To: <422785@nixpkgs.nixlore.dev>
References: <422785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422785#issuecomment-3137600225
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just gave the `unityhub` package from the patched fork branch a test, however I am unable to normally start Unity. Running it from Unity Hub or Alcom and it fails with this error in info-log.json:
```json
{"timestamp":"2025-07-30T18:36:08.273Z","level":"info","moduleName":"LaunchProcess","pid":843147,"message":"Spawning editor instance with command:  /home/lemon/Documents/Unity/Installs/2022.3.22f1/Editor/Unity , and arguments:  [ '-projectpath', '/home/lemon/Documents/Unity/Projects/<project>', '-useHub', '-hubIPC', '-cloudEnvironment', 'production', '-licensingIpc', 'LicenseClient-lemon', '-hubSessionId', '<redacted>', '-accessToken', '<redacted>' ]"}
{"timestamp":"2025-07-30T18:36:08.289Z","level":"info","moduleName":"LaunchProcess","pid":843147,"message":"child process exited with code 127"}
{"timestamp":"2025-07-30T18:36:08.289Z","level":"error","moduleName":"EditorApp","pid":843147,"message":"Editor exited with code 127"}
{"timestamp":"2025-07-30T18:36:08.295Z","level":"error","moduleName":"LocalProjectService","pid":843147,"message":"Error while opening a local new project Error: Editor exited with code 127\n    at ChildProcess.<anonymous> (/nix/store/9bi7q54k8wgahiis869qkzkgpbmnxg6j-unityhub-3.13.0/opt/unityhub/resources/app.asar/build/main/services/editorApp/editorapp.js:1:2807)\n    at ChildProcess.emit (node:events:530:35)\n    at ChildProcess.emit (node:domain:489:12)\n    at maybeClose (node:internal/child_process:1101:16)\n    at ChildProcess._handle.onexit (node:internal/child_process:304:5)\n    at Process.callbackTrampoline (node:internal/async_hooks:130:17)"}
```
Running the exact command it tried in the terminal informs me that it does not like the dynamically linked exe:
```
Could not start dynamically linked executable: /home/lemon/Documents/Unity/Installs/2022.3.22f1/Editor/Unity
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```
If I run the command with steam-run like so `steam-run /home/lemon/Documents/Unity/Installs/2022.3.22f1/Editor/Unity -projectpath /home/lemon/Documents/Unity/Projects/<project> -useHub -hubIPC -cloudEnvironment production -licensingIpc LicenseClient-lemon -hubSessionId <redacted> -accessToken <redacted>` then Unity will start up.

I used to run it fine (without needing steam-run) before the build was broken, so not sure what's up with it
