From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Tue, 05 Mar 2024 05:21:27 +0000
Message-ID: <286522.c1977988672@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1977988672
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On plasma6-x11 with intel graphics,  I'm getting an occasional hang, where it seems kwin itself gets stuck for 2-3 seconds. Related logs below. Any idea if this could be a NixOS config specific issue? Else will file an upstream bug.
```
kwin_x11[1109]: kwin_core: XCB error: 152 (BadDamage), sequence: 44279, resource id: 18966973, major code: 143 (DAMAGE), minor code: 2 (Destroy)
kwin_x11[1109]: kwin_core: XCB error: 3 (BadWindow), sequence: 44280, resource id: 60817466, major code: 129 (SHAPE), minor code: 6 (Input)
```
I'm also getting locale (`i18n.defaultLocale = 'en_CA.UTF-8'`) related errors in the log for `org.kde.powerdevil.backlighthelper`/`sddm-helper`, although there does not seem to be any practical issue. 
```
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
```
