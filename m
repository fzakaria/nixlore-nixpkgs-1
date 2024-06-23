From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_swaybg_fails_to_render_webp:_Couldn=E2=80=99t_recognize_the?= =?utf-8?q?_image_file_format?=
Date: Sun, 23 Jun 2024 17:27:01 +0000
Message-ID: <321983.c2185200014@nixpkgs.nixlore.dev>
In-Reply-To: <321983@nixpkgs.nixlore.dev>
References: <321983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321983#issuecomment-2185200014
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i tested creating a local overlay adding a similar attribute:

```
prev.swaybg.overrideAttrs (oa: {
  postInstall = ''
    # Pull in WebP and JXL support
    export GDK_PIXBUF_MODULE_FILE="${pkgs.gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
      extraLoaders = [
        pkgs.libjxl
        pkgs.librsvg
        pkgs.webp-pixbuf-loader
        pkgs.libheif.out
      ];
    }}"
  '';
})
```

it looks like this did not resolve the issue yet however.
