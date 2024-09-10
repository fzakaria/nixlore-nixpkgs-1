From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mako: include systemd user service
Date: Tue, 10 Sep 2024 07:37:32 +0000
Message-ID: <340872.r2291611904@nixpkgs.nixlore.dev>
In-Reply-To: <340872@nixpkgs.nixlore.dev>
References: <340872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340872#pullrequestreview-2291611904
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Final unit looks good

```ini
[Unit]
Description=Lightweight Wayland notification daemon
Documentation=man:mako(1)
PartOf=graphical-session.target
After=graphical-session.target

[Service]
Type=dbus
BusName=org.freedesktop.Notifications
ExecCondition=/bin/sh -c '[ -n "$WAYLAND_DISPLAY" ]'
ExecStart=/nix/store/r31886m7fyv3cpkwcl1snrl7617bqyvc-mako-1.9.0/bin/mako
ExecReload=/nix/store/r31886m7fyv3cpkwcl1snrl7617bqyvc-mako-1.9.0/bin/makoctl reload

[Install]
WantedBy=graphical-session.target
```

Reviewed-by: Scrumplex <Scrumplex@users.noreply.github.com>
