From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wine: WINEPREFIX doesn't auto upgrade due to failing timestamp check
Date: Thu, 20 Jun 2024 19:52:37 +0000
Message-ID: <321334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321334
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Wine uses a timestamp file to determine whether its `WINEPREFIX` needs to be upgraded:

> `.update-timestamp`: contains the last modified date of file `/usr/share/wine/wine.inf`. It is used by WINE to determine if a prefix is out of date, and automatically update it if needed.

(source: [FreeBSD manual](https://docs-archive.freebsd.org/doc/13.0-RELEASE/usr/local/share/doc/freebsd/en/books/handbook/configuring-wine-installation.html))

This doesn't work for nixpkgs, because the mtime for `wine.inf` is set to `1`.

```
$ stat /nix/store/4b856zxvn3vbkvwpj2q6jyq4g9qjkdzc-wine-wow-9.0/share/wine/wine.inf 
...
Modify: 1970-01-01 01:00:01.000000000 +0100
```

As a result, wine may run with an un-upgraded `WINEPREFIX` which leads to issues such as #321332

### Additional context
Maybe-related: https://github.com/NixOS/nixpkgs/pull/256270


### Maintainers
@avnik @bendlas  @jmc-figueira @reckenrode @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321334
