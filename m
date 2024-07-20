From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: john: package should disable UnRAR code or be marked unfree
Date: Sat, 20 Jul 2024 13:11:14 +0000
Message-ID: <328659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328659
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See their [`README-DISTROS`](https://github.com/openwall/john/blob/367d6438e6bd5cfd20f3290aac479ab4f1e5fea2/doc/README-DISTROS):

```
Our source tree includes ClamAV unrar code which is non-free.  Distros can build
without it using --without-unrar option to configure (crippling the RAR v3
formats a little).  Simply deleting src/unrar*.[ch] before running configure
will infer that option as well.
```

We neither remove the code nor pass the configuration option, so `license = licenses.gpl2Plus;` seems incorrect. I noticed this when glancing at https://github.com/NixOS/nixpkgs/pull/328618.

cc @offlinehacker @matthewbauer @CherryKitten

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328659
