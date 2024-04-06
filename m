From: "ekisu" <ekisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KOReader crashes when using some plugins
Date: Sat, 06 Apr 2024 01:23:36 +0000
Message-ID: <301975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301975
X-GitHub-Login: ekisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When opening KOReader version v2024.03.1, some plugins that rely on internet connection crash upon usage. Some errors are shown on stdout, apparently showing that openssl is missing:

```
04/05/24-20:10:30 INFO  Loading plugins from directory: plugins 
04/05/24-20:10:30 WARN  Error when loading plugins/wallabag.koplugin/main.lua error loading module 'ssl.core' from file 'common/ssl.so':
        libssl.so.1.1: cannot open shared object file: No such file or directory 
04/05/24-20:10:30 WARN  Error when loading plugins/exporter.koplugin/main.lua plugins/exporter.koplugin/target/flomo.lua:8: loop or previous error loading module 'socketutil' 
04/05/24-20:10:30 WARN  Error when loading plugins/newsdownloader.koplugin/main.lua plugins/newsdownloader.koplugin/epubdownloadbackend.lua:9: loop or previous error loading module 'socketutil' 
04/05/24-20:10:30 INFO  Loading plugins from directory: /home/ramon/.config/koreader/plugins/ 
/nix/store/7r347pbj46h8xqv8vsr2q3i3f6d7vi19-luajit-2.1.1693350652/bin/luajit: plugins/opds.koplugin/opdspse.lua:9: loop or previous error loading module 'socketutil'
stack traceback:
        [C]: in function 'require'
        plugins/opds.koplugin/opdspse.lua:9: in main chunk
        [C]: in function 'require'
        plugins/opds.koplugin/opdsbrowser.lua:12: in main chunk
        [C]: in function 'require'
        plugins/opds.koplugin/opdscatalog.lua:5: in main chunk
        [C]: in function 'require'
        plugins/opds.koplugin/main.lua:23: in function 'showCatalog'
        plugins/opds.koplugin/main.lua:46: in function 'callback'
        frontend/ui/widget/touchmenu.lua:921: in function 'onMenuSelect'
        frontend/ui/widget/touchmenu.lua:216: in function 'handleEvent'
        ...
        frontend/ui/widget/container/widgetcontainer.lua:101: in function 'handleEvent'
        frontend/ui/widget/container/widgetcontainer.lua:83: in function 'propagateEvent'
        frontend/ui/widget/container/widgetcontainer.lua:101: in function 'handleEvent'
        frontend/ui/uimanager.lua:907: in function 'sendEvent'
        frontend/ui/uimanager.lua:53: in function '__default__'
        frontend/ui/uimanager.lua:1436: in function 'handleInputEvent'
        frontend/ui/uimanager.lua:1536: in function 'handleInput'
        frontend/ui/uimanager.lua:1580: in function 'run'
        ./reader.lua:280: in main chunk
        [C]: at 0x004062d0
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. open KOReader on a terminal
2. try opening the OPDS Browser

### Expected behavior
No crashes

### Notify maintainers

@contrun @neonfuz 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.90.3-microsoft-standard-WSL2, Ubuntu, 22.04.2 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.20.5`
 - nixpkgs: `/nix/store/dfwrffdwrrybch69gawdj9qd1rnp7mnk-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301975
