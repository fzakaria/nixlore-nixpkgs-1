From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libchamplain: default to libsoup_3
Date: Wed, 16 Apr 2025 07:07:20 +0000
Message-ID: <399078.c2808603423@nixpkgs.nixlore.dev>
In-Reply-To: <399078@nixpkgs.nixlore.dev>
References: <399078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399078#issuecomment-2808603423
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using just `grep` and looking at the found expressions, reverse dependencies depending on `libsoup_2_4` version of `libchamplain`:

- `gthumb`: leaf, uses `webkitgtk_4_0` and `libsoup_2_4`, newer versions [not supported](https://gitlab.gnome.org/GNOME/gthumb/-/issues/244), might need to disable [webservices support](https://gitlab.gnome.org/GNOME/gthumb/-/blob/535a0ce7244325b4222dfad37e49a2120e3cce51/meson.build#L203-209).
- `lifeograph`: leaf, no other obvious `libsoup` dependencies
- `gpx-viewer`: leaf, no other obvious `libsoup` dependencies
- `geeqie`: leaf, no other obvious `libsoup` dependencies

The last three should probably be fine to switch to `libchamplain_libsoup3` on master, as it provides the same API.

Once all of these are migrated, `libchamplain` support for `libsoup_2_4` can be dropped.
