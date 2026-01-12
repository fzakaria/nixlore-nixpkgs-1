From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: Duplicate icon in plasma with URL Handler tag if .local/share/plasma-systemmonitor/overview.page exists.
Date: Mon, 12 Jan 2026 22:31:53 +0000
Message-ID: <391341.c3740817059@nixpkgs.nixlore.dev>
In-Reply-To: <391341@nixpkgs.nixlore.dev>
References: <391341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391341#issuecomment-3740817059
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's also worth noting that as per spec (https://gitlab.freedesktop.org/xdg/startup-notification/-/blob/master/doc/startup-notification.xml?ref_type=heads#L179) StartupWMClass is case-sensitive and from what I can tell the WM class the vscode uses is `code` not `Code`. So it might also make sense to deviate from upstream here for correctness. Though it seems that desktop environments don't actually enforce the case-sensitivity so it doesn't matter too much at the end of the day.

According to [source](https://github.com/electron/electron/pull/858/files#diff-a32d64e31d22ece7b18e048d2681ee222cdafcab350cd17e97a3c67119296fbbR185), Electron applications export WMClass based on the application name, both the original binary name (?) and converted to lowercase (but not converted to uppercase).
And apparently it does matter on some distros, seeing how all the Gentoo guys are complaining in that issue.
You are indeed right btw, I checked it with `qdbus` and:
```
$ qdbus org.kde.KWin /KWin queryWindowInfo
activities: 41c983eb-3c8c-4ba4-8f12-d19da6c01ca5
caption: 🗐: - 🖹: code.desktop
clientMachine: 
desktopFile: code
desktops: c4a2fd6c-7225-4311-8686-6b8199b6680e
fullscreen: false
height: 800
keepAbove: false
keepBelow: false
layer: 2
localhost: true
maximizeHorizontal: 0
maximizeVertical: 0
minimized: false
noBorder: false
resourceClass: code   <--
resourceName: code  <--
role: 
skipPager: false
skipSwitcher: false
skipTaskbar: false
type: 0
uuid: {3de07e96-535c-41e5-a935-7f5947b22c7a}
width: 1200
x: 168
y: 46
```
This issue is broader than just plasma-systemmonitor though. It causes any instance launched by `code.desktop` to have `Visual Studio Code - URL Handler` as window class / title. Despite `code-url-handler` having `NoDisplay=true`.

https://github.com/user-attachments/assets/54342214-f2db-49a4-85e7-283b8dd71ec9
