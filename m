From: "italopaesano" <italopaesano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: winetricks: not working on WoW64 wine build, detection mechanism fails due to wrapper scripts
Date: Mon, 05 Oct 2026 13:10:05 +0000
Message-ID: <338367.c5995119836@nixpkgs.nixlore.dev>
In-Reply-To: <338367@nixpkgs.nixlore.dev>
References: <338367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338367#issuecomment-5995119836
X-GitHub-Login: italopaesano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming this is still present on NixOS 26.05 (`nixos-version` 26.05.11216), with
`wine-wow64-11.0` and `winetricks-20260125`, both from nixpkgs. Any winetricks verb dies
during initialization with the same symptoms already described:
```
warning: Unknown file arch of /run/current-system/sw/bin/wine.
...
warning: WoW64 type could not be detected.
...
warning: wine cmd.exe /c echo '%AppData%' returned empty string, error message ""
```
`od -An -t x1 -j 0x12 -N 1 "$(command -v wine)"` returns `32` (part of the shebang path),
confirming `wine` really is a bash wrapper, not an ELF, exactly as described above.

Two workarounds confirmed working, neither needs a `wine64` symlink:

1. **Simplest**: `WINE64=$(command -v wine) winetricks <verb>` — takes the first branch of
   winetricks' own detection logic (`if [ -n "${WINE64}" ]; then true`), so it's an
   intentional escape hatch, not a hack.
2. **Using the official `WINE_BIN`/`WINESERVER_BIN` override** added by winetricks PR #2318
   (already present in winetricks-20260125): setting `WINE_BIN="$(command -v wine)"` alone
   does **not** help, because it still resolves to the same wrapper script that
   `winetricks_get_file_arch()` can't read. What *does* work is pointing it at the real ELF
   that nixpkgs' wine wrapper hides behind a dot-prefix in the same directory:

   ```sh
   WINE_REAL="$(dirname "$(readlink -f "$(command -v wine)")")/.wine"
   WINE_BIN="$WINE_REAL" WINESERVER_BIN="$(command -v wineserver)" winetricks <verb>
   ```
   With this, winetricks correctly detects "new wow64 mode" and proceeds normally.

Posting this mainly as a confirmation that the issue is still live with current nixpkgs
packages, plus the `WINE_BIN` angle in case it's useful for whoever picks this up — the fix
most people will reach for first (PR #431117, respecting `WINE_BIN`/`WINESERVER_BIN` with
defaults) seems to assume the user points it at a real binary, which a plain
`command -v wine` won't give you on this wrapper layout.
