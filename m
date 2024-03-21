From: "laengepl" <laengepl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma6 system monitor fails to load sensors
Date: Thu, 21 Mar 2024 10:13:53 +0000
Message-ID: <297684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297684
X-GitHub-Login: laengepl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When starting the system monitor app, no sensors are loaded

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable plasma through `services.desktopManager.plasma6.enable = true;` and `services.xserver.displayManager.defaultSession = "plasma";`
2. Start plasma-systemmonitor

### Expected behavior
The system monitor app loads with all its sensors

### Screenshots
![grafik](https://github.com/NixOS/nixpkgs/assets/44291400/1281f0e7-02b2-4037-8e6b-4c9a47964d42)

### Additional context
Tested on a new user on the same system, same result
```
[user@system:~]$ plasma-systemmonitor 
qt.qml.typeresolution.cycle: Cyclic dependency detected between "qrc:/qt/qml/org/kde/desktop/private/TextFieldContextMenu.qml" and "qrc:/qt/qml/org/kde/desktop/MenuItem.qml"
kf.package: Path traversal attempt detected: "/nix/store/0xqr3234s5c5fn81krwa7xbw4larmdpa-libksysguard-6.0.2/share/ksysguard/sensorfaces/org.kde.ksysguard.linechart/contents/faceproperties" is not inside "/nix/store/6rd9pz13dl1jq4nggjcjn1qq66wc6cs9-system-path/share/ksysguard/sensorfaces/org.kde.ksysguard.linechart/"
kf.package: Could not find required file "FaceProperties" for package "/nix/store/6rd9pz13dl1jq4nggjcjn1qq66wc6cs9-system-path/share/ksysguard/sensorfaces/org.kde.ksysguard.linechart/" should be QList("faceproperties")
qrc:/qt/qml/org/kde/ksysguard/page/PageContents.qml:273: TypeError: Value is null and could not be converted to an object
kf.package: Path traversal attempt detected: "/nix/store/0xqr3234s5c5fn81krwa7xbw4larmdpa-libksysguard-6.0.2/share/ksysguard/sensorfaces/org.kde.ksysguard.linechart/contents/faceproperties" is not inside "/nix/store/6rd9pz13dl1jq4nggjcjn1qq66wc6cs9-system-path/share/ksysguard/sensorfaces/org.kde.ksysguard.linechart/"
kf.package: Could not find required file "FaceProperties" for package "/nix/store/6rd9pz13dl1jq4nggjcjn1qq66wc6cs9-system-path/share/ksysguard/sensorfaces/org.kde.ksysguard.linechart/" should be QList("faceproperties")
qrc:/qt/qml/org/kde/ksysguard/page/PageContents.qml:273: TypeError: Value is null and could not be converted to an object
kf.package: Path traversal attempt detected: "/nix/store/0xqr3234s5c5fn81krwa7xbw4larmdpa-libksysguard-6.0.2/share/ksysguard/sensorfaces/org.kde.ksysguard.linechart/contents/faceproperties" is not inside "/nix/store/6rd9pz13dl1jq4nggjcjn1qq66wc6cs9-system-path/share/ksysguard/sensorfaces/org.kde.ksysguard.linechart/"
kf.package: Could not find required file "FaceProperties" for package "/nix/store/6rd9pz13dl1jq4nggjcjn1qq66wc6cs9-system-path/share/ksysguard/sensorfaces/org.kde.ksysguard.linechart/" should be QList("faceproperties")
qrc:/qt/qml/org/kde/ksysguard/page/PageContents.qml:273: TypeError: Value is null and could not be converted to an object
qrc:/qt/qml/org/kde/ksysguard/page/EditablePage.qml?page=history.page:223:9: QML Loader: Binding loop detected for property "height"
file:///nix/store/dxb6rwq951n1ajlsvmgb5ivaqcpy203z-kirigami-6.0.0/lib/qt-6/qml/org/kde/kirigami/Dialog.qml:334:18: QML ScrollView: Binding loop detected for property "calculatedImplicitWidth"
file:///nix/store/dxb6rwq951n1ajlsvmgb5ivaqcpy203z-kirigami-6.0.0/lib/qt-6/qml/org/kde/kirigami/Dialog.qml:386:33: QML Binding: Binding loop detected for property "target"
kf.package: Path traversal attempt detected: "/nix/store/0xqr3234s5c5fn81krwa7xbw4larmdpa-libksysguard-6.0.2/share/ksysguard/sensorfaces/org.kde.ksysguard.textonly/contents/faceproperties" is not inside "/nix/store/6rd9pz13dl1jq4nggjcjn1qq66wc6cs9-system-path/share/ksysguard/sensorfaces/org.kde.ksysguard.textonly/"
kf.package: Could not find required file "FaceProperties" for package "/nix/store/6rd9pz13dl1jq4nggjcjn1qq66wc6cs9-system-path/share/ksysguard/sensorfaces/org.kde.ksysguard.textonly/" should be QList("faceproperties")
org.kde.ksysguard.plugin.network: Helper process terminated abnormally: "The process doesn't have permission to open the capture source"
qrc:/qt/qml/org/kde/ksysguard/page/PageContents.qml:273: TypeError: Value is null and could not be converted to an object
kf.package: Path traversal attempt detected: "/nix/store/0xqr3234s5c5fn81krwa7xbw4larmdpa-libksysguard-6.0.2/share/ksysguard/sensorfaces/org.kde.ksysguard.textonly/contents/faceproperties" is not inside "/nix/store/6rd9pz13dl1jq4nggjcjn1qq66wc6cs9-system-path/share/ksysguard/sensorfaces/org.kde.ksysguard.textonly/"
kf.package: Could not find required file "FaceProperties" for package "/nix/store/6rd9pz13dl1jq4nggjcjn1qq66wc6cs9-system-path/share/ksysguard/sensorfaces/org.kde.ksysguard.textonly/" should be QList("faceproperties")
qrc:/qt/qml/org/kde/ksysguard/page/PageContents.qml:273: TypeError: Value is null and could not be converted to an object
kf.package: Path traversal attempt detected: "/nix/store/0xqr3234s5c5fn81krwa7xbw4larmdpa-libksysguard-6.0.2/share/ksysguard/sensorfaces/org.kde.ksysguard.textonly/contents/faceproperties" is not inside "/nix/store/6rd9pz13dl1jq4nggjcjn1qq66wc6cs9-system-path/share/ksysguard/sensorfaces/org.kde.ksysguard.textonly/"
kf.package: Could not find required file "FaceProperties" for package "/nix/store/6rd9pz13dl1jq4nggjcjn1qq66wc6cs9-system-path/share/ksysguard/sensorfaces/org.kde.ksysguard.textonly/" should be QList("faceproperties")
qrc:/qt/qml/org/kde/ksysguard/page/PageContents.qml:273: TypeError: Value is null and could not be converted to an object
kf.package: Path traversal attempt detected: "/nix/store/0xqr3234s5c5fn81krwa7xbw4larmdpa-libksysguard-6.0.2/share/ksysguard/sensorfaces/org.kde.ksysguard.piechart/contents/faceproperties" is not inside "/nix/store/6rd9pz13dl1jq4nggjcjn1qq66wc6cs9-system-path/share/ksysguard/sensorfaces/org.kde.ksysguard.piechart/"
kf.package: Could not find required file "FaceProperties" for package "/nix/store/6rd9pz13dl1jq4nggjcjn1qq66wc6cs9-system-path/share/ksysguard/sensorfaces/org.kde.ksysguard.piechart/" should be QList("faceproperties")
qrc:/qt/qml/org/kde/ksysguard/page/PageContents.qml:273: TypeError: Value is null and could not be converted to an object
kf.package: Path traversal attempt detected: "/nix/store/0xqr3234s5c5fn81krwa7xbw4larmdpa-libksysguard-6.0.2/share/ksysguard/sensorfaces/org.kde.ksysguard.piechart/contents/faceproperties" is not inside "/nix/store/6rd9pz13dl1jq4nggjcjn1qq66wc6cs9-system-path/share/ksysguard/sensorfaces/org.kde.ksysguard.piechart/"
kf.package: Could not find required file "FaceProperties" for package "/nix/store/6rd9pz13dl1jq4nggjcjn1qq66wc6cs9-system-path/share/ksysguard/sensorfaces/org.kde.ksysguard.piechart/" should be QList("faceproperties")
qrc:/qt/qml/org/kde/ksysguard/page/PageContents.qml:273: TypeError: Value is null and could not be converted to an object
kf.package: Path traversal attempt detected: "/nix/store/0xqr3234s5c5fn81krwa7xbw4larmdpa-libksysguard-6.0.2/share/ksysguard/sensorfaces/org.kde.ksysguard.piechart/contents/faceproperties" is not inside "/nix/store/6rd9pz13dl1jq4nggjcjn1qq66wc6cs9-system-path/share/ksysguard/sensorfaces/org.kde.ksysguard.piechart/"
kf.package: Could not find required file "FaceProperties" for package "/nix/store/6rd9pz13dl1jq4nggjcjn1qq66wc6cs9-system-path/share/ksysguard/sensorfaces/org.kde.ksysguard.piechart/" should be QList("faceproperties")
qrc:/qt/qml/org/kde/ksysguard/page/PageContents.qml:273: TypeError: Value is null and could not be converted to an object

```
### Notify maintainers
@ilya-fedin
@K900
@LunNova
@mjm
@NickCao
@SuperSandro2000
@ttuegel

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 6 paths will be fetched (0.75 MiB download, 10.20 MiB unpacked):
  /nix/store/pqraddz55s3qlsjxs71zwjchj0c4csfw-file-5.45
  /nix/store/27g0inj79hpzaw31kqshbv5v9caz3qac-gnu-config-2023-09-19
  /nix/store/3wwka0sn2h96cmqxyclj2vba26a5sk1s-gnumake-4.4.1
  /nix/store/3125ahv429pk8sxnfhj5l3f2ph7jllrk-patchelf-0.15.0
  /nix/store/v099hqvw5z87423p4hz1vfhzaqa07dii-stdenv-linux
  /nix/store/zfgzsn57hhv547x3qmxgpf9y8a320mjr-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/27g0inj79hpzaw31kqshbv5v9caz3qac-gnu-config-2023-09-19' from 'https://cache.nixos.org'...
copying path '/nix/store/pqraddz55s3qlsjxs71zwjchj0c4csfw-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/3wwka0sn2h96cmqxyclj2vba26a5sk1s-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/3125ahv429pk8sxnfhj5l3f2ph7jllrk-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/zfgzsn57hhv547x3qmxgpf9y8a320mjr-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/v099hqvw5z87423p4hz1vfhzaqa07dii-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.1, NixOS, 24.05 (Uakari), 24.05.20240319.b06025f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/zaza7mgggz4m5h6z18kajabf4wciaj47-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297684
