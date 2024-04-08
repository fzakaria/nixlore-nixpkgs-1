From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: IPX suport is broken in dosbox-x on Apple Silicon without --disable-shared configure key
Date: Mon, 08 Apr 2024 12:41:17 +0000
Message-ID: <302558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302558
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/joncampbell123/dosbox-x/issues/995

Fix:

```
    (pkgs.dosbox-x.overrideAttrs (oldAttrs: rec {
      # needed for IPX to work
      # see https://github.com/joncampbell123/dosbox-x/issues/995#issuecomment-473715542
      configureFlags = oldAttrs.configureFlags ++ [ "--disable-shared" ];
    }))
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302558
