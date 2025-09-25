From: "stefankreutz" <stefankreutz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Settings no longer shows the Remote Desktop settings
Date: Thu, 25 Sep 2025 22:53:07 +0000
Message-ID: <361163.c3336171808@nixpkgs.nixlore.dev>
In-Reply-To: <361163@nixpkgs.nixlore.dev>
References: <361163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361163#issuecomment-3336171808
X-GitHub-Login: stefankreutz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to set up remote *login* (headless multi-user) but remote *assistance* (connecting to a runnnig GNOME session) works as described in [gnome-remote-desktop's README](https://gitlab.gnome.org/GNOME/gnome-remote-desktop/-/blob/0040410bfaf197eeb43d02b641bdaab3253994ac/README.md) with current nixos-unstable:

Log in via SSH, and forward the RDP port:

```bash
ssh -t -o "ExitOnForwardFailure yes" -L 3389:localhost:3389 example.com -- systemd-run --user --wait --pty -- bash -il
```

Create a self-signed TLS certificate:

```bash
mkdir -p ~/.local/share/gnome-remote-desktop/
openssl req -x509 -newkey rsa:4096 -sha256 -days 3650 -nodes -keyout ~/.local/share/gnome-remote-desktop/tls.key -out ~/.local/share/gnome-remote-desktop/tls.crt -subj '/CN=localhost'
```

Configure gnome-remote-desktop service:

```bash
grdctl rdp set-tls-key ~/.local/share/gnome-remote-desktop/tls.key
grdctl rdp set-tls-cert ~/.local/share/gnome-remote-desktop/tls.crt                                                                                                                                                                            grdctl rdp clear-credentials
grdctl rdp set-credentials # May trigger graphical keychain creation prompt.
grdctl rdp set-port 3389 # Default RDP port.
grdctl rdp disable-port-negotiation
grdctl rdp disable-view-only                                                                                                                                                                                                                   grdctl rdp enable
```

Enable gnome-remote-desktop-service declaratively:

```nix
systemd.user.services.gnome-remote-desktop = {
  wantedBy = [ "default.target" ];
  unitConfig.ConditionUser = "!@system";
};
```

... or imperatively:

```bash
systemctl --user enable --now gnome-remote-desktop.service # Unless enabled declaratively.
```

Connect using an RDP client:

```bash
wlfreerdp /v:localhost /cert:ignore /u:alex /p:sesame
```
