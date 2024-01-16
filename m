From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome: don't include gnome-themes-extra by default
Date: Tue, 16 Jan 2024 12:39:59 +0000
Message-ID: <278941.c1893662901@nixpkgs.nixlore.dev>
In-Reply-To: <278941@nixpkgs.nixlore.dev>
References: <278941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278941#issuecomment-1893662901
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then that sounds like an insufficient heuristic in those programs. (I guess they detect if GTK theme ends with `-dark`.) The proper method would be checking the [x-d-p settings portal](https://flatpak.github.io/xdg-desktop-portal/docs/doc-org.freedesktop.portal.Settings.html#description). Or if the portal is not available, they could try looking at [`gtk-application-prefer-dark-theme` setting](https://docs.gtk.org/gtk3/property.Settings.gtk-application-prefer-dark-theme.html) (make sure you have both of those [set properly](https://wiki.archlinux.org/title/GTK#Dark_theme_variant)).
