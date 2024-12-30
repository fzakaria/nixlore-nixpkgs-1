From: "willifan" <willifan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [bug] `protonmail-desktop`: segfault on open
Date: Mon, 30 Dec 2024 23:35:59 +0000
Message-ID: <365156.c2566008868@nixpkgs.nixlore.dev>
In-Reply-To: <365156@nixpkgs.nixlore.dev>
References: <365156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365156#issuecomment-2566008868
X-GitHub-Login: willifan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have manually copied `proton-mail.desktop` into `/usr/share/applications` to see if this changes anything. Im getting more output than before, but it still segfaults.

Output without the .desktop file
```00:21:13.058 (main)     › App start is mac: false is windows: false islinux: true version: 1.6.0 params [
  '/nix/store/rc3yljx670hm0yh6h5vi5qdq4fmikc61-electron-unwrapped-33.3.0/libexec/electron/electron',
  '/nix/store/zdg8ihsz8xkrjc85vfx3irqmg2v30m43-protonmail-desktop-1.6.0/share/proton-mail/app.asar',
  '--ozone-platform-hint=auto',
  '--enable-features=WaylandWindowDecorations',
  '--enable-wayland-ime=true'
]
00:21:13.068 (main)     › Build info: {"idaTag":"ida-251","buildTag":"ida-251","appVersion":"1.6.0"}
00:21:13.068 (main)     › Desktop features: inapppayments:true, themeselection:true, earlyaccess:true, multiaccount:true, latestversioncheck:true, installsource:true, mailtotelemetry:false, esuserchoice:true, fulltheme:true, storeversion:true, heartbeatmetrics:true, statstelemetry:true
00:21:13.260 (protocol) › Checking default mailto
00:21:13.262 (protocol) › Missing proton-mail.desktop file
Segmentation fault (core dumped)
```
Output with the .desktop file:
```
00:25:32.255 (main)     › App start is mac: false is windows: false islinux: true version: 1.6.0 params [
  '/nix/store/rc3yljx670hm0yh6h5vi5qdq4fmikc61-electron-unwrapped-33.3.0/libexec/electron/electron',
  '/nix/store/zdg8ihsz8xkrjc85vfx3irqmg2v30m43-protonmail-desktop-1.6.0/share/proton-mail/app.asar',
  '--ozone-platform-hint=auto',
  '--enable-features=WaylandWindowDecorations',
  '--enable-wayland-ime=true'
]
00:25:32.263 (main)     › Build info: {"idaTag":"ida-251","buildTag":"ida-251","appVersion":"1.6.0"}
00:25:32.264 (main)     › Desktop features: inapppayments:true, themeselection:true, earlyaccess:true, multiaccount:true, latestversioncheck:true, installsource:true, mailtotelemetry:false, esuserchoice:true, fulltheme:true, storeversion:true, heartbeatmetrics:true, statstelemetry:true
00:25:32.449 (protocol) › Checking default mailto
00:25:32.725 (protocol) › App default mailto client status {
  isDefault: true,
  wasChecked: true,
  shouldBeDefault: false,
  wasDefaultInPast: true,
  lastReport: { wasDefault: false, timestamp: 0 }
}
00:25:32.727 (update)   › Initialization of update checks.
00:25:32.728 (update)   › Checking for new valid version.
Segmentation fault (core dumped)
```
