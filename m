From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: parabolic: desktop file doesn't use wrapped executable
Date: Wed, 14 May 2025 09:32:38 +0000
Message-ID: <406983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406983
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I've been trying to figure out why launching parabolic through the terminal was working but through rofi it was broken by missing fonts, programs etc.

Turns out the desktop file for parabolic runs the executable directly bypassing the wrapper because the desktop file is generated with that as the Exec path https://github.com/NickvisionApps/Parabolic/blob/a690d2ce85e70cf3bb68f09c34c7c5e7b35ab723/resources/linux/org.nickvision.tubeconverter.desktop.in#L5C1-L5C62

### Steps to reproduce

* Run `org.nickvision.tubeconverter` through terminal and see everything working
* Open the desktop file through rofi of any other means and see it not working

### Expected behaviour

Execute the wrapped version

### Screenshots

![Image](https://github.com/user-attachments/assets/034d4f38-e2a9-4c53-ad3c-18ecc7d35f7a)

### Relevant log output

```console
May 14 19:30:33 nixmi org.nickvision.[3365023]: g_settings_schema_source_lookup: assertion 'source != NULL' failed
May 14 19:30:33 nixmi org.nickvision.tubeconverter.gnome[3365023]: [INFO] Started GTK application.
May 14 19:30:33 nixmi org.nickvision.tubeconverter.gnome[3365023]: file: /build/source/org.nickvision.tubeconverter.gnome/src/application.cpp(39:26) `void Nickvision::TubeConverter::GNOME::Application::onStartup(GtkApplication*)`
May 14 19:30:33 nixmi org.nickvision.[3365023]: AdwNavigationPage 0x25fb9f40 is missing a title. To hide a header bar title, consider using AdwHeaderBar:show-title instead.
May 14 19:30:33 nixmi org.nickvision.[3365023]: AdwNavigationPage 0x2600ea40 is missing a title. To hide a header bar title, consider using AdwHeaderBar:show-title instead.
May 14 19:30:33 nixmi org.nickvision.tubeconverter.gnome[3365023]: [INFO] Connected to Linux taskbar.
May 14 19:30:33 nixmi org.nickvision.tubeconverter.gnome[3365023]: file: /build/source/libparabolic/src/controllers/mainwindowcontroller.cpp(231:25) `const Nickvision::TubeConverter::Shared::Models::StartupInformation& Nickvision::TubeConverter::Shared::Controllers::Main>
May 14 19:30:33 nixmi org.nickvision.tubeconverter.gnome[3365023]: [ERROR] yt-dlp not found.
May 14 19:30:33 nixmi org.nickvision.tubeconverter.gnome[3365023]: file: /build/source/libparabolic/src/controllers/mainwindowcontroller.cpp(241:25) `const Nickvision::TubeConverter::Shared::Models::StartupInformation& Nickvision::TubeConverter::Shared::Controllers::Main>
May 14 19:30:33 nixmi org.nickvision.tubeconverter.gnome[3365023]: [ERROR] ffmpeg not found.
May 14 19:30:33 nixmi org.nickvision.tubeconverter.gnome[3365023]: file: /build/source/libparabolic/src/controllers/mainwindowcontroller.cpp(245:25) `const Nickvision::TubeConverter::Shared::Models::StartupInformation& Nickvision::TubeConverter::Shared::Controllers::Main>
May 14 19:30:33 nixmi org.nickvision.tubeconverter.gnome[3365023]: [ERROR] aria2c not found.
May 14 19:30:33 nixmi org.nickvision.tubeconverter.gnome[3365023]: file: /build/source/libparabolic/src/controllers/mainwindowcontroller.cpp(249:25) `const Nickvision::TubeConverter::Shared::Models::StartupInformation& Nickvision::TubeConverter::Shared::Controllers::Main>
May 14 19:30:33 nixmi org.nickvision.tubeconverter.gnome[3365023]: [INFO] Loaded 0 historic download(s).
May 14 19:30:33 nixmi org.nickvision.tubeconverter.gnome[3365023]: file: /build/source/libparabolic/src/models/downloadmanager.cpp(176:21) `size_t Nickvision::TubeConverter::Shared::Models::DownloadManager::startup(bool)`
May 14 19:30:33 nixmi org.nickvision.tubeconverter.gnome[3365023]: [INFO] Found 0 recoverable download(s).
May 14 19:30:33 nixmi org.nickvision.tubeconverter.gnome[3365023]: file: /build/source/libparabolic/src/models/downloadmanager.cpp(186:21) `size_t Nickvision::TubeConverter::Shared::Models::DownloadManager::startup(bool)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.12-xanmod1, NixOS, 25.05 (Warbler), 25.05.20250503.7a2622e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/racci/.config/nix/nix.conf:/nix/store/j3bp4jsvshxa143dxanxqdp0mbbd9sac-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/racci/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/racci/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/racci/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/jxs248g15qklggm9gfyddq822vkcrfg2-lix-2.91.1/share`
 - nixpkgs: `/nix/store/n5xdr9b74ni7iiqgbcv636a6d4ywfhbn-source`



### Notify maintainers

@getchoo @normalcea 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/406983
