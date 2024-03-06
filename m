From: "adob" <adob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt6.qtspeech: unable to located text-to-speech plugins
Date: Wed, 06 Mar 2024 08:27:09 +0000
Message-ID: <293701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293701
X-GitHub-Login: adob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Out of the box, qt6.qtspeech package doesn't work. During runtime, the application reports that "No text-to-speech plug-ins were found".

The issue can be remedied by manually adding the plugin path (`/nix/store/ir569nch0vb0xhgkzywi4jx7n0qd155k-qtspeech-6.6.2/lib/qt-6/plugins`) at runtime using QCoreApplication::addLibraryPath().


### Steps To Reproduce
Steps to reproduce the behavior:
``` 
    QCoreApplication::addLibraryPath("/nix/store/ir569nch0vb0xhgkzywi4jx7n0qd155k-qtspeech-6.6.2/lib/qt-6/plugins");
    QTextToSpeech tts;
    tts.say("j1 OK");
```

### Expected behavior
QTextToSpeech should work out of the box.

### Notify maintainers
@milahu
@NickCao

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-94-generic, Linux Mint, 21.3 (Virginia), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.20.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293701
