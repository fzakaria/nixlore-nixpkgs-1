From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: pressure-vessel does not detect pre-generated locales
Date: Fri, 20 Mar 2026 15:22:26 +0000
Message-ID: <354887.c4098990959@nixpkgs.nixlore.dev>
In-Reply-To: <354887@nixpkgs.nixlore.dev>
References: <354887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354887#issuecomment-4098990959
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just confirming this still occurs for me as well. Log below but nothing new AFAICT. This is from the steam D3D12 initialization it does at startup.

configs are:

- https://github.com/coreyoconnor/home-hive/blob/main/modules/desktop/locales.nix
- https://github.com/coreyoconnor/home-hive/blob/main/defaults/default.nix#L46

which set 

```
i18n.supportedLocales = [ "all" ];
i18n.defaultLocale = "en_US.UTF-8";
```

Cannot set `defaultLocale` to `en_US.utf8`. `en_US.utf8` is not a valid nix os locale (?). So perhaps that really is what the issue is? Just a mismatched naming convention? 

logs:

```
Mar 20 08:15:51 glowness steam[28686]: Initializing D3D12.
Mar 20 08:15:51 glowness steam[28686]: D3D12CreateDevice failed with error 0x80004001
Mar 20 08:15:54 glowness steam[28686]: pressure-vessel-wrap[30160]: W: Unable to determine architecture of provider / ldconfig: Error reading "(null)" ELF header: invalid `Elf' handle
Mar 20 08:15:54 glowness steam[28686]: pressure-vessel-wrap[30160]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
Mar 20 08:15:54 glowness steam[28686]: pressure-vessel-wrap[30160]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
Mar 20 08:15:57 glowness steam[28686]: setlocale "en_US.UTF-8": No such file or directory
Mar 20 08:15:57 glowness steam[28686]: pv-locale-gen: Missing locale en_US.UTF-8 (found in $LANG)
Mar 20 08:15:57 glowness steam[28686]: pv-locale-gen: Generating locale en_US.UTF-8...
Mar 20 08:15:57 glowness steam[28686]: pv-locale-gen: Generated locale en_US.UTF-8 successfully
Mar 20 08:15:57 glowness steam[28686]: pv-adverb[30309]: W: Container startup will be faster if missing locales are created at OS level
```
