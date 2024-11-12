From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ventoy missing code to enable GUI
Date: Tue, 12 Nov 2024 12:19:50 +0000
Message-ID: <355407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355407
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Ventoy and ventoy-full both do not have the GUI for the application applied by default. The following code will enable it for either GTK and QT respectively.

To fix the no GUI issue, add these options to the package:

for GNOME:
```
environment.systemPackages = with pkgs; [
    (ventoy.override {
      defaultGuiType = "gtk3";
      withGtk3 = true;
    })
];
```

For KDE:
```
environment.systemPackages = with pkgs; [
    (ventoy.override {
      defaultGuiType = "qt5";
      withQt5 = true;
    })
]; 
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install ventoy or ventoy-full
2. Realize there is no GUI application.
3. Add the proper code for your DE in the steps above and switch your build.

### Expected behavior
The application should have a GUI for all users to enjoy by default.

### Additional context
Credit for this quick fix goes to @balataca 

https://github.com/NixOS/nixpkgs/issues/332703#issuecomment-2436260056

### Notify maintainers
@AndersonTorres

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355407
