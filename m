From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i18n.inputMethod.ibus: add waylandFrontend option
Date: Thu, 15 Jan 2026 20:23:57 +0000
Message-ID: <384689.c3756714025@nixpkgs.nixlore.dev>
In-Reply-To: <384689@nixpkgs.nixlore.dev>
References: <384689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384689#issuecomment-3756714025
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> though that might break other WMs if the system contains them as well.

Yeah it's really unclear to me how this can work well on systems with multiple sessions types installed. It doesn't fit well with having a flag in the OS module.

| Desktop Environment | Should set GTK/QT_IM_MODULE env var | Should use ibusAutostart | Should be started by DE |
|---------------------|------------------------------|-------------------|---------------|
| GNOME | No | No | Yes |
| Plasma Wayland | No | No | Yes |
| Sway | IDK? | Yes? | No |
| i3 | Yes | Yes | No |

Combining this PR with #480471 should be sufficient for plasma wayland or gnome, it won't leave a good solution for people mixing session types though.
