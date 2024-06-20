From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: winbox: may fail due to outdated WINEPREFIX
Date: Thu, 20 Jun 2024 19:50:27 +0000
Message-ID: <321332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321332
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`winePackages.stable` was upgraded from 8 -> 9 in #281752, causing Winbox to fail to start if it has previously run using wine 8 (e.g. NixOS 23.11):

```
0024:err:module:import_dll Library coml2.dll (which is needed by L"C:\\windows\\system32\\ole32.dll") not found
0024:err:module:import_dll Library ole32.dll (which is needed by L"Z:\\nix\\store\\gba7rmwkk2fkidzh2xnamaq6kvh3576p-winbox64.exe") not found
0024:err:module:loader_init Importing dlls for L"Z:\\nix\\store\\gba7rmwkk2fkidzh2xnamaq6kvh3576p-winbox64.exe" failed, status c0000135
```

### Workaround
Updating the Winbox `WINEPREFIX` fixes it, which leads me to believe we should have wine update the `WINEPREFIX`. A manual `wineboot -u` fixes it (even though `rundll` crashes, which I didn't investigate any further).

Note: I believe wine should actually auto upgrade its `WINEPREFIX` but this functionality is broken on NixOS. Refer to the bug report which should get automatically linked below.

### Notify maintainers
@yrd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321332
