From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musescore segfaults
Date: Mon, 08 Jan 2024 13:19:24 +0000
Message-ID: <279594.c1880993145@nixpkgs.nixlore.dev>
In-Reply-To: <279594@nixpkgs.nixlore.dev>
References: <279594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279594#issuecomment-1880993145
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce. For comparison:

```
❯ nix run nixpkgs#musescore
warning: AWS error uploading 'nix-cache-info': Access Denied
14:13:20.394 | INFO  | main_thread     | GlobalModule::onPreInit | log path: /home/turion/.local/share/MuseScore/MuseScore4/logs/MuseScore_240108_141320.log
14:13:20.394 | INFO  | main_thread     | GlobalModule::onPreInit | === Started MuseScore 4.2.0, build number  ===
14:13:20.395 | WARN  | main_thread     | IpcSocket::connect | failed connect to server
14:13:20.395 | WARN  | main_thread     | IpcSocket::connect | failed connect to server
14:13:20.395 | INFO  | main_thread     | IpcSocket::connect | success connected to ipc server
14:13:20.395 | INFO  | 139679427241664 | IpcServer::listen | id: "1d18ad6e899f4f75a6fd94b195e85dd8" 
14:13:20.464 | WARN  | main_thread     | DiagnosticsModule::onInit | crash handling disabled
14:13:20.520 | ERROR | main_thread     | MuseSamplerLibHandler::MuseSamplerLibHandler | Unable to open MuseSampler library, path: /home/turion/.local/share/MuseSampler/lib/libMuseSamplerCoreLib.so
14:13:20.520 | ERROR | main_thread     | MuseSamplerResolver::checkLibrary | Incompatible MuseSampler library; ignoring
14:13:20.521 | ERROR | main_thread     | MuseSamplerLibHandler::MuseSamplerLibHandler | Unable to open MuseSampler library, path: libMuseSamplerCoreLib.so
14:13:20.521 | ERROR | main_thread     | MuseSamplerResolver::checkLibrary | Incompatible MuseSampler library; ignoring
14:13:20.523 | WARN  | main_thread     | Qt              | QIODevice::read (QFile, "/home/turion/.local/share/MuseScore/MuseScore4/shortcuts.xml"): device not open
14:13:20.523 | WARN  | main_thread     | Qt              | QIODevice::read (QFile, "/home/turion/.local/share/MuseScore/MuseScore4/midi_mappings.xml"): device not open
14:13:20.544 | WARN  | main_thread     | AbstractCloudService::readTokens | Could not find the tokens file: /home/turion/.local/share/MuseScore/MuseScore4/musescorecom_cred.dat
14:13:20.545 | WARN  | main_thread     | AbstractCloudService::readTokens | Could not find the tokens file: /home/turion/.local/share/MuseScore/MuseScore4/audiocom_cred.dat
14:13:20.883 | ERROR | main_thread     | PluginsConfiguration::updatePluginsConfiguration | [401] Die Datei existiert nicht
14:13:21.738 | ERROR | main_thread     | App::run        | error: qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"
[...]
```

Can you run:

```
❯ nix shell nixpkgs#musescore -c which mscore 
/nix/store/hm1yqnljprcna5f7849asqm91fhw9caz-musescore-4.2.0/bin/mscore
```
