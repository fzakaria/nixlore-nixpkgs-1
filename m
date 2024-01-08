From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: musescore segfaults
Date: Mon, 08 Jan 2024 12:28:01 +0000
Message-ID: <279594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279594
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`musescore` segfaults when running like this:

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run nixpkgs#musescore`
2. segfault

### Additional context

```
13:24:38.593 | INFO  | main_thread     | GlobalModule::onPreInit | log path: /home/m/.local/share/MuseScore/MuseScore4/logs/MuseScore_240108_132438.log
13:24:38.593 | INFO  | main_thread     | GlobalModule::onPreInit | === Started MuseScore 4.2.0, build number  ===
13:24:38.596 | WARN  | main_thread     | IpcSocket::connect | failed connect to server
13:24:38.596 | WARN  | main_thread     | IpcSocket::connect | failed connect to server
13:24:38.597 | INFO  | main_thread     | IpcSocket::connect | success connected to ipc server
13:24:38.597 | INFO  | 140550011455168 | IpcServer::listen | id: "9a19ea8036f440ccbe5852d70fb74f85" 
13:24:38.649 | WARN  | main_thread     | DiagnosticsModule::onInit | crash handling disabled
13:24:38.689 | ERROR | main_thread     | MuseSamplerLibHandler::MuseSamplerLibHandler | Unable to open MuseSampler library, path: /home/m/.local/share/MuseSampler/lib/libMuseSamplerCoreLib.so
13:24:38.689 | ERROR | main_thread     | MuseSamplerResolver::checkLibrary | Incompatible MuseSampler library; ignoring
13:24:38.691 | ERROR | main_thread     | MuseSamplerLibHandler::MuseSamplerLibHandler | Unable to open MuseSampler library, path: libMuseSamplerCoreLib.so
13:24:38.691 | ERROR | main_thread     | MuseSamplerResolver::checkLibrary | Incompatible MuseSampler library; ignoring
13:24:38.693 | WARN  | main_thread     | Qt              | QIODevice::read (QFile, "/home/m/.local/share/MuseScore/MuseScore4/shortcuts.xml"): device not open
13:24:38.693 | WARN  | main_thread     | Qt              | QIODevice::read (QFile, "/home/m/.local/share/MuseScore/MuseScore4/midi_mappings.xml"): device not open
13:24:38.709 | WARN  | main_thread     | AbstractCloudService::readTokens | Could not find the tokens file: /home/m/.local/share/MuseScore/MuseScore4/musescorecom_cred.dat
13:24:38.709 | WARN  | main_thread     | AbstractCloudService::readTokens | Could not find the tokens file: /home/m/.local/share/MuseScore/MuseScore4/audiocom_cred.dat
Segmentation fault 
```

### Notify maintainers

@doronbehar @schuelermine @turion 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.git.d02d818f22c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/var/src/nixpkgs`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279594
