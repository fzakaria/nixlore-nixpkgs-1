From: "lzpreslav" <lzpreslav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: don't break code signing on macOS
Date: Thu, 12 Jun 2025 06:59:11 +0000
Message-ID: <410404.c2965361529@nixpkgs.nixlore.dev>
In-Reply-To: <410404@nixpkgs.nixlore.dev>
References: <410404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410404#issuecomment-2965361529
X-GitHub-Login: lzpreslav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue for me, this broke running `pkgs.firefox-bin`:
```
default	09:41:07.665479+0300	kernel	Checking in with amfid for DER org.mozilla.firefox
default	09:41:07.666254+0300	kernel	AMFI: /nix/store/a1vr5p056kdy8hi9rqnplb9rpsg0q8wd-firefox-bin-139.0.4/Applications/Firefox.app/Contents/MacOS/.firefox-old doesn't have DER entitlements and will not work in a future release
default	09:41:07.668447+0300	runningboardd	Calculated state for app<application.org.mozilla.firefox.2126835.2127057(501)>: running-active (role: UserInteractive) (endowments: <private>)
default	09:41:07.686197+0300	amfid	/nix/store/a1vr5p056kdy8hi9rqnplb9rpsg0q8wd-firefox-bin-139.0.4/Applications/Firefox.app/Contents/MacOS/.firefox-old not valid: Error Domain=AppleMobileFileIntegrityError Code=-420 "The signature on the file is invalid" UserInfo={NSURL=file:///nix/store/a1vr5p056kdy8hi9rqnplb9rpsg0q8wd-firefox-bin-139.0.4/Applications/Firefox.app/Contents/MacOS/.firefox-old, NSLocalizedDescription=The signature on the file is invalid}
default	09:41:07.686419+0300	kernel	AMFI: When validating /nix/store/a1vr5p056kdy8hi9rqnplb9rpsg0q8wd-firefox-bin-139.0.4/Applications/Firefox.app/Contents/MacOS/.firefox-old:
  Code has restricted entitlements, but the validation of its code signature failed.
Unsatisfied Entitlements:
default	09:41:07.686428+0300	kernel	mac_vnode_check_signature: /nix/store/a1vr5p056kdy8hi9rqnplb9rpsg0q8wd-firefox-bin-139.0.4/Applications/Firefox.app/Contents/MacOS/.firefox-old: code signature validation failed fatally: When validating /nix/store/a1vr5p056kdy8hi9rqnplb9rpsg0q8wd-firefox-bin-139.0.4/Applications/Firefox.app/Contents/MacOS/.firefox-old:
  Code has restricted entitlements, but the validation of its code signature failed.
Unsatisfied Entitlements:
default	09:41:07.686445+0300	kernel	proc 32583: load code signature error 4 for file ".firefox-old"
```
I'm using home-manager with `package = pkgs.firefox-bin` and starting it from the Dock
