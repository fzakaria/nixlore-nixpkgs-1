From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_swaybg_fails_to_render_webp:_Couldn=E2=80=99t_recognize_the?= =?utf-8?q?_image_file_format?=
Date: Sun, 23 Jun 2024 15:14:33 +0000
Message-ID: <321983.c2185036606@nixpkgs.nixlore.dev>
In-Reply-To: <321983@nixpkgs.nixlore.dev>
References: <321983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321983#issuecomment-2185036606
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Programs generally do not load stuff from `/run/current-system/sw/lib` – otherwise, we could return to just using `/usr/lib`. In this case, you need to add `webp-pixbuf-loader` to `swaybg` package [using a wrapper](https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks-wrapgappsnoguihook) that sets `GDK_PIXBUF_MODULE_FILE` environment variable. See eog for an example:

https://github.com/NixOS/nixpkgs/blob/2b14afdba35b51a1a9f841d695d2254f5f1eadca/pkgs/desktops/gnome/core/eog/default.nix#L84-L95

Also please always open an issue downstream (in Nixpkgs) before going upstream, unless you are sure it is an upstream issue.
