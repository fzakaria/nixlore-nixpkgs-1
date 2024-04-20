From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `kdePackages.kio` retains references to `-dev` packages
Date: Sat, 20 Apr 2024 21:24:58 +0000
Message-ID: <305632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305632
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`kdePackages.kio` retains references to `-dev` packages, bloating the closure massively.

### Steps To Reproduce
```
$ nix build nixpkgs#kdePackages.kio

$ grep -R '\-dev\b' result/
grep: result/bin/ktelnetservice6: binary file matches
grep: result/bin/ktrash6: binary file matches
grep: result/libexec/kf6/kiod6: binary file matches
grep: result/libexec/kf6/kioexec: binary file matches
grep: result/libexec/kf6/kioworker: binary file matches
```
### Expected behavior

I'd expect to see no such results. If comparing to qt5:
```
$ nix build nixpkgs#libsForQt5.kio

$ grep -R '\-dev\b' result/

```
### Screenshots
n/a

### Additional context

Seems related to some wrapping issue. For example:
```
$ strings result/bin/ktrash6 | grep '\-dev\b'
/nix/store/847pfl81687mbv7b357hbd12gp3i5wl8-kconfigwidgets-6.1.0-dev/lib/qt-6/plugins
/nix/store/41nc88zacn50550kpffas76a8xwqx2c0-kwidgetsaddons-6.1.0-dev/lib/qt-6/plugins
/nix/store/0yyn0w6qqc74m9h6yi2ym4nzaqwhyayv-kcompletion-6.1.0-dev/lib/qt-6/plugins
/nix/store/3ara62wpa7q63mykzn1sj1s6gawczyq5-kiconthemes-6.1.0-dev/lib/qt-6/plugins
/nix/store/srdqfgirigavrqy9c83xqmhqdp5017by-kitemviews-6.1.0-dev/lib/qt-6/plugins
    --prefix 'QT_PLUGIN_PATH' ':' '/nix/store/847pfl81687mbv7b357hbd12gp3i5wl8-kconfigwidgets-6.1.0-dev/lib/qt-6/plugins' \
    --prefix 'QT_PLUGIN_PATH' ':' '/nix/store/41nc88zacn50550kpffas76a8xwqx2c0-kwidgetsaddons-6.1.0-dev/lib/qt-6/plugins' \
    --prefix 'QT_PLUGIN_PATH' ':' '/nix/store/0yyn0w6qqc74m9h6yi2ym4nzaqwhyayv-kcompletion-6.1.0-dev/lib/qt-6/plugins' \
    --prefix 'QT_PLUGIN_PATH' ':' '/nix/store/3ara62wpa7q63mykzn1sj1s6gawczyq5-kiconthemes-6.1.0-dev/lib/qt-6/plugins' \
    --prefix 'QT_PLUGIN_PATH' ':' '/nix/store/srdqfgirigavrqy9c83xqmhqdp5017by-kitemviews-6.1.0-dev/lib/qt-6/plugins' \
```
### Notify maintainers

  @ilya-fedin
  @K900
  @LunNova
  @mjm
  @NickCao
  @SuperSandro2000
  @ttuegel

### Metadata

All examples above were built against 5c24cf2f0a12ad855f444c30b2421d044120c66f

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305632
