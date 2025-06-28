From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs.sh: fix for macos sandbox
Date: Sat, 28 Jun 2025 20:10:18 +0000
Message-ID: <414448.c3016010151@nixpkgs.nixlore.dev>
In-Reply-To: <414448@nixpkgs.nixlore.dev>
References: <414448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414448#issuecomment-3016010151
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says c1cc6ff0c0680ae6d8228953ebba93c131e04775 `patch-shebangs.sh: fix for macos sandbox` breaks various packages on `x86_64-linux` in` staging`. `busybox` example:

```
$ nix build nixpkgs/staging#busybox -L
...
busybox> patching script interpreter paths in /nix/store/wxsnmxdj6892ykhjmqs78nksfzamca6m-busybox-1.36.1/default.script
busybox> /nix/store/wxsnmxdj6892ykhjmqs78nksfzamca6m-busybox-1.36.1/default.script: interpreter directive changed from "#!/bin/sh" to "/nix/store/wxsnmxdj6892ykhjmqs78nksfzamca6m-busybox-1.36.1/bin/sh"
busybox> /nix/store/vhwhh4qfsf9ifh28gdf4925c9hphf2rv-patch-shebangs.sh: line 80: /nix/store/wxsnmxdj6892ykhjmqs78nksfzamca6m-busybox-1.36.1/default.script: Permission denied
```
