From: "timlinux" <timlinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [bug] `protonmail-desktop`: segfault on open
Date: Thu, 25 Dec 2025 06:38:06 +0000
Message-ID: <365156.c3691014519@nixpkgs.nixlore.dev>
In-Reply-To: <365156@nixpkgs.nixlore.dev>
References: <365156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365156#issuecomment-3691014519
X-GitHub-Login: timlinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it will not launch even with the work around:

```
cd ~.config
rm -rf "Proton Mail/"

timlinux  ~/.config  ♥ 06:33  XDG_SESSION_TYPE=x11 proton-mail
06:33:55.674 (main)         › AppID generated {
  id: 'b314b393-7f56-4933-b8d1-44f89bc7a2d7',
  hash: '5c831cf3ab09f117db1461896c1e8cb086d00734dc275787cc51f1f419bdce51',
  distribution: 0.3613756270306465
}
06:33:55.683 (settings)     › Settings not found, using default settings
06:33:55.711 (main)         › App start is mac: false is windows: false islinux: true version: 1.9.1 params [
  '/nix/store/hq39h8n7mj8q950i28b8vh5ghsbaz3wc-electron-unwrapped-37.10.2/libexec/electron/electron',
  '/nix/store/cfgn6m50x4lpni1bww7bvv2fzrj9m3b7-protonmail-desktop-1.9.1/share/proton-mail/app.asar'
]
06:33:55.713 (main)         › Build info: {"idaTag":"ida-359","buildTag":"ida-359","appVersion":"1.9.1"}
06:33:55.713 (main)         › Desktop features: inapppayments:true, themeselection:true, earlyaccess:true, multiaccount:true, latestversioncheck:true, installsource:true, mailtotelemetry:false, mailtoupdate:true, esuserchoice:true, fulltheme:true, storeversion:true, heartbeatmetrics:true, statstelemetry:true, restrictedthemeselection:true, clearappmodal:true
06:33:55.720 (main)         › Enable check default mail to app
06:33:55.721 (protocol)     › Requested to check if app default mailto. Current status: true
06:33:55.722 (protocol)     › Storing default protocols: {
  mailto: {
    shouldBeDefault: true,
    wasDefaultInPast: false,
    lastReport: { wasDefault: false, timestamp: 0 },
    canUpdateDefault: true
  }
}
06:33:55.853 (protocol)     › Checking default mailto
06:33:55.855 (protocol)     › Missing proton-mail.desktop file
fish: Job 1, 'XDG_SESSION_TYPE=x11 proton-mail' terminated by signal SIGSEGV (Address boundary error)

```
