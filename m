From: "EBADBEEF" <EBADBEEF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: pressure-vessel does not detect pre-generated locales
Date: Tue, 27 Oct 2026 19:54:03 +0000
Message-ID: <354887.c6452084898@nixpkgs.nixlore.dev>
In-Reply-To: <354887@nixpkgs.nixlore.dev>
References: <354887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354887#issuecomment-6452084898
X-GitHub-Login: EBADBEEF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LOCALE_ARCHIVE is passed into pressure-vessel but /run/current-system is not. /nix/store is passed in. See no current-system in the pressure vessel rootfs here:
```
$ ls -l /proc/$(pidof -s pv-adverb)/root/run/
total 0
drwx------  2 user user  60 Oct 27 12:33 dbus/
drwx------ 10 user user 360 Oct 27 12:33 host/
lrwxrwxrwx  1 user user  62 Oct 27 12:33 opengl-driver -> ../nix/store/7sam78s2clnxw8xqx2r63insz2925j87-graphics-drivers/
lrwxrwxrwx  1 user user  68 Oct 27 12:33 opengl-driver-32 -> ../nix/store/ci6qbb0ciss3sa9kxddd1ml7vbap90fc-graphics-drivers-32bit/
drwxr-xr-x  3 user user 140 Oct 27 12:33 pressure-vessel/
drwx------  4 user user  80 Oct 27 12:33 systemd/
drwxr-xr-x  9 root root 220 Oct 27 12:47 udev/
drwx------  3 user user  60 Oct 27 12:33 user/
```

One way to fix it is to resolve the link before entering bwrap by overriding steam:
```
fixedSteam = pkgs.steam.override {
  extraPreBwrapCmds = ''
    export LOCALE_ARCHIVE="$(readlink -f "$LOCALE_ARCHIVE")"
  '';
}
```

Then you can use fixedSteam.run or fixedSteam.run-free to get steam-run.

(Edit: I do wonder if this could possibly cause issues on a nixos-switch that changes the locales while running steam...)
