From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lib2geom:_1.3_=E2=86=92_1.4?=
Date: Fri, 12 Jul 2024 22:28:36 +0000
Message-ID: <326652.c2226440037@nixpkgs.nixlore.dev>
In-Reply-To: <326652@nixpkgs.nixlore.dev>
References: <326652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326652#issuecomment-2226440037
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like Inkscape 1.3 is not compatible with this:

```
/build/inkscape-1.3.2_2023-11-25_091e20ef0f/src/live_effects/lpe-tiling.cpp:451:137: error: no match for 'operator*' (operand types are 'Geom::Affine' and 'Geom::Point')
  451 |                     finalit *=  gapp.inverse() *  Geom::Translate(spcenter).inverse() * originatrans.withoutTranslation().inverse() * r * translate * Geom::Translate(spcenter) ;
      |                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ ^ ~~~~~~~~~
      |                                                                                                                                     |     |
      |                                                                                                                                     |     Geom::Point
      |                                                                                                                                     Geom::Affine
```
