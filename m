From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] GNOME updates 2024-07-03
Date: Thu, 04 Jul 2024 14:14:58 +0000
Message-ID: <324341.c2209104185@nixpkgs.nixlore.dev>
In-Reply-To: <324341@nixpkgs.nixlore.dev>
References: <324341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324341#issuecomment-2209104185
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Changes look okay, here is a few things I noticed:

> epiphany: 46.1 -> 46.2

No arrow.

> gexiv2: 0.14.2 → 0.14.3

[Deprecation of two functions](https://gitlab.gnome.org/GNOME/gexiv2/-/commit/5e6d5c29bf45592d59a96e6b6de87f66bddbf4b2) is weard in a patch version but probably should not be an obstacle for backport.

> gnome.gnome-control-center: 46.2 → 46.3

https://gitlab.gnome.org/GNOME/gnome-control-center/-/commit/51bf36ac68051aaf183c1aa0b45b8af7cc479c70 sounds like an easy way to skip some tests, maybe upstream should use `auto` features so that distros can turn it into hard dependency.

Also the `Xvfb` check sounds like maybe we no longer need to use `xvfb-run`.

> gnome.gnome-initial-setup: 46.2 → 46.3
> I don't know why we need to set PKG_CONFIG_SYSTEMD_SYSUSERSDIR so I just dropped it,
> it looks like the prefix is properly replaced in upstream's meson.build via pkgconfig_define.

:+1: Looks like it [used `prefix`](https://gitlab.gnome.org/GNOME/gnome-initial-setup/-/commit/6e9f8dba99a855a5be7525a7007f8230782d8342) from the start. Maybe we had a systemd version that used a different variable at the time – I recall there were some issues regarding this in the past.

> https://gitlab.gnome.org/GNOME/gnome-shell/-/compare/46.2...46.3.1
> I am mostly confused by [b9b5f9a](https://gitlab.gnome.org/GNOME/gnome-shell/-/commit/b9b5f9ad2a96c8d20f8472bd72dc3e289822cae6), actually I don't think we need jasmine-gjs in 46.x.

I think that is used by tests, which we do not run, so it is not relevant for now. Also, you are right, GNOME Shell only switched to Jasmine from jsUnit [last month](https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/3164), so the commit message is probably unchanged from the cherry-picked commit.

Also looks like it removes `gtk3` and `libstartup_notification` dependencies: https://gitlab.gnome.org/GNOME/gnome-shell/-/commit/27b9985da3f4e098e1bb9aa27a15d9151af7efc4
