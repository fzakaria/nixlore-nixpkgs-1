From: "abeforgit" <abeforgit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdenetwork-filesharing does not work in dolphin
Date: Thu, 22 Feb 2024 00:18:10 +0000
Message-ID: <290515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290515
X-GitHub-Login: abeforgit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As described at https://apps.kde.org/kdenetwork_filesharing/ this app is supposed to enable the "share" screen of file properties in dolphin. For me this doesn't work: the "share" tab is available but it is empty.

As far as I can tell I have set up samba and usershares correctly, as I'm able to make new usershares and connect to other hosts on the network using the command line tools.
Usershares I make also show up as expected in the "samba status" app.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install the kdenetwork_filesharing package in a KDE environment
2. open up dolphin and right-click a folder (not a symlink)
3. choose "properties"
4. go to the "share" tab
5. observe it is empty

### Expected behavior
I expect the share tab to contain similar options as shown at https://apps.kde.org/kdenetwork_filesharing/

### Screenshots
the empty "share" tab:

![image](https://github.com/NixOS/nixpkgs/assets/16419862/859163fe-e2b0-49f9-8df0-05bd62d90dab)

the usershares showing up correctly in the "samba status" app:

![image](https://github.com/NixOS/nixpkgs/assets/16419862/cd666bbc-9551-4fa7-a47d-5c06adf5b4c9)

### Additional context

When launching dolphin from the command line, I get the following output when accessing the "file properties":
```
true
actions!!!
QQmlComponent: Component is not ready
qrc:/org.kde.filesharing.samba/qml/main.qml:12:1: QML StackView: push: qrc:/org.kde.filesharing.samba/qml/MissingSambaPage.qml:18 Cannot assign to non-existent property "explanation"
```
To me this seems to be trying to render the missing samba page and somehow failing. From looking around I noticed that the plugin has a feature to let you install samba if you don't have it, for less ehm "strict" OSes. This could mean that despite my efforts it still doesn't find samba, and that resolving that will resolve the issue.

### Notify maintainers

@ttuegel

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.01 MiB download, 0.05 MiB unpacked):
  /nix/store/yq9qag5ak3w15nhcqplnhxpny6295l36-stdenv-linux
copying path '/nix/store/yq9qag5ak3w15nhcqplnhxpny6295l36-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.78, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/gzf4zwcakda1nykn6h0avh45xhjhvsz4-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290515
