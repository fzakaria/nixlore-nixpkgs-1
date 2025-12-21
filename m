From: "elquike" <elquike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: sensors requires additional configuration
Date: Sun, 21 Dec 2025 17:22:14 +0000
Message-ID: <376795.c3679114967@nixpkgs.nixlore.dev>
In-Reply-To: <376795@nixpkgs.nixlore.dev>
References: <376795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376795#issuecomment-3679114967
X-GitHub-Login: elquike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same thing happens with zfspool.

I don't know if I should open a new bug because it seems similar and the solution proposed by [oliverpool](https://github.com/oliverpool) can be used:

```
"go.d/zfspool.conf" = pkgs.writeText "zfspool.conf" ''
  jobs:
    - name: zfspool
      binary_path: ${pkgs.zfs}/bin/zpool
  '';
```
