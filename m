From: "FilipeS0usa" <FilipeS0usa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankama-launcher: 3.12.39 -> 3.13.5
Date: Thu, 05 Jun 2025 07:55:25 +0000
Message-ID: <413130.c2943138094@nixpkgs.nixlore.dev>
In-Reply-To: <413130@nixpkgs.nixlore.dev>
References: <413130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413130#issuecomment-2943138094
X-GitHub-Login: FilipeS0usa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone have problems trying to opening the launcher?

This is the error I was getting:
![image](https://github.com/user-attachments/assets/e2376857-aa18-48c1-9b31-507fad45dced)

And this is the logs:
```
6/5/2025, 8:52:49 AM.244 - error: [1015 AUTO_UPDATER] error, Error: APPIMAGE env is not defined
    at Object.t.newError (/nix/store/hzg6h31iqzpcaw1z8l50ry3h3m766h53-ankama-launcher-3.12.39-extracted/resources/app.asar/main.js:1:54548)
    at Object.task (/nix/store/hzg6h31iqzpcaw1z8l50ry3h3m766h53-ankama-launcher-3.12.39-extracted/resources/app.asar/main.js:184:186233)
    at d.executeDownload (/nix/store/hzg6h31iqzpcaw1z8l50ry3h3m766h53-ankama-launcher-3.12.39-extracted/resources/app.asar/main.js:71:80166) Error: APPIMAGE env is not defined
    at Object.t.newError (/nix/store/hzg6h31iqzpcaw1z8l50ry3h3m766h53-ankama-launcher-3.12.39-extracted/resources/app.asar/main.js:1:54548)
    at Object.task (/nix/store/hzg6h31iqzpcaw1z8l50ry3h3m766h53-ankama-launcher-3.12.39-extracted/resources/app.asar/main.js:184:186233)
    at d.executeDownload (/nix/store/hzg6h31iqzpcaw1z8l50ry3h3m766h53-ankama-launcher-3.12.39-extracted/resources/app.asar/main.js:71:80166)
6/5/2025, 8:52:49 AM.244 - error: [MAIN] Autoupdater failed
6/5/2025, 8:52:49 AM.244 - info: [MAIN] primarySetups
6/5/2025, 8:52:49 AM.246 - error: [1074 MAIN] A fatal error occurred (unhandled rejection) Error: APPIMAGE env is not defined
    at Object.t.newError (/nix/store/hzg6h31iqzpcaw1z8l50ry3h3m766h53-ankama-launcher-3.12.39-extracted/resources/app.asar/main.js:1:54548)
    at Object.task (/nix/store/hzg6h31iqzpcaw1z8l50ry3h3m766h53-ankama-launcher-3.12.39-extracted/resources/app.asar/main.js:184:186233)
    at d.executeDownload (/nix/store/hzg6h31iqzpcaw1z8l50ry3h3m766h53-ankama-launcher-3.12.39-extracted/resources/app.asar/main.js:71:80166)
6/5/2025, 8:52:49 AM.252 - error: [1083 SENTRY] Sending error data to sentry, event id: 54ccdd2afb0748ca8e5e11ca57f2b94b
```

For me to be able to put it to work I had to create a new package by myself...

```nix
let
  inherit (pkgs) fetchurl appimage-run writeShellScriptBin;
  appImage = fetchurl {
    url = "https://launcher.cdn.ankama.com/installers/production/Dofus%203.0-Setup-x86_64.AppImage";
    sha256 = "sha256-JWibomXFlyH0TbD7gY26HrmRCJLnSOBq9mDPIszbEUc="; # Replace with correct hash
  };
in

writeShellScriptBin "dofus" ''
  exec ${appimage-run}/bin/appimage-run ${appImage} "$@"
''
```
