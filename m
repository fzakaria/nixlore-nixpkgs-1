From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rerun: init at 0.13.0
Date: Fri, 16 Feb 2024 19:46:00 +0000
Message-ID: <289150.rc1492919291@nixpkgs.nixlore.dev>
In-Reply-To: <289150.patch.135fd532b758@nixpkgs.nixlore.dev>
References: <289150@nixpkgs.nixlore.dev> <289150.patch.135fd532b758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289150#discussion_r1492919291
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix

```
[2024-02-16T19:45:03Z INFO  xkbcommon_dl] Failed loading `libxkbcommon.so.0`. Error: CantOpen(DlOpen { desc: "libxkbcommon.so.0: cannot open shared object file: No such file or directory" })
[2024-02-16T19:45:03Z INFO  xkbcommon_dl] Failed loading `libxkbcommon.so`. Error: CantOpen(DlOpen { desc: "libxkbcommon.so: cannot open shared object file: No such file or directory" })
```


Ah yes, these wonderful rust packages that don't know to do `DT_NEEDED` and rely on `dlopen` instead...
