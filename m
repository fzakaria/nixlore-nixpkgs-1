From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pkgs/phosh,phoc:_0.44.1_=E2=86=92_0.48.0_&_pkgs?= =?utf-8?q?/phrog:_init?=
Date: Sun, 18 May 2025 20:23:15 +0000
Message-ID: <408420.c2889192747@nixpkgs.nixlore.dev>
In-Reply-To: <408420@nixpkgs.nixlore.dev>
References: <408420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408420#issuecomment-2889192747
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
      services.greetd.settings.default_session.command =
        let
          script = (
            pkgs.writeShellScriptBin "fart" ''
              export XDG_CURRENT_DESKTOP=Phosh:GNOME

              export GNOME_SESSION_AUTOSTART_DIR=/usr/share/phrog/autostart:/etc/phrog/autostart

              if command -v systemd-cat >/dev/null 2>&1; then
                exec > >(systemd-cat --identifier=phrog) 2>&1
              elif command -v logger >/dev/null 2>&1; then
                exec > >(logger -s -t phrog) 2>&1
              fi

              exec ${pkgs.dbus}/bin/dbus-run-session ${pkgs.phoc}/bin/phoc -S -E '${pkgs.gnome-session}/bin/gnome-session --session=phrog'
            ''
          );
        in
        "${script}/bin/fart";

```

Phrog is stuck at an infinite loading screen all the time. I don't know what to do.
