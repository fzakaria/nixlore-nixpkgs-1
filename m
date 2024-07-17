From: "kovidgoyal" <kovidgoyal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `google-fonts` breaks Noto Color Emoji in Kitty
Date: Wed, 17 Jul 2024 16:04:25 +0000
Message-ID: <327846.c2233675798@nixpkgs.nixlore.dev>
In-Reply-To: <327846@nixpkgs.nixlore.dev>
References: <327846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327846#issuecomment-2233675798
X-GitHub-Login: kovidgoyal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will be because google-fonts is installing the COLRv1 version of the NotoEmoji. As far as I can tell this doesnt render in FreeType, at all. Attached is a simple C program to demonstrate.
```c

#define FONT_PATH  "/t/Noto-COLRv1.ttf"
#define CHARACTER 0x1f600

#include <ft2build.h>
#include FT_FREETYPE_H
#include FT_BITMAP_H

int main() {
    FT_Library ft;
    if (FT_Init_FreeType(&ft)) {
        fprintf(stderr, "Could not init freetype library\n");
        return 1;
    }
    FT_Face face;
    if (FT_New_Face(ft, FONT_PATH, 0, &face)) {
        fprintf(stderr, "Could not open font\n");
        FT_Done_FreeType(ft);
        return 1;
    }
    FT_Set_Char_Size(face, 0, 48 * 64, 300, 300);
    FT_UInt glyph_index = FT_Get_Char_Index(face, CHARACTER);
    FT_Bitmap* bitmap = &face->glyph->bitmap;
    FT_Color*         palette;
    FT_LayerIterator  iterator = {0};

    FT_Bool  have_layers;
    FT_UInt  layer_glyph_index = 0;
    FT_UInt  layer_color_index = 0;
    FT_Error error = FT_Palette_Select( face, 0, &palette );
    if ( error ) { return 1; }
    have_layers = FT_Get_Color_Glyph_Layer(face, glyph_index, &layer_glyph_index, &layer_color_index, &iterator);
    printf("COLR information: have_layers: %d num_layers: %d\n", have_layers, iterator.num_layers);

    return 0;

}
```
Change the FONT_PATH at the top to the path to the NOTO ttf.
Run with:
```sh
gcc -I/usr/include/freetype2 ft.c -o ft -lfreetype && ./ft
```
See output:
```
COLR information: have_layers: 0 num_layers: 0
```
FreeType thinks the glyph has no color layers when using the COLRv1 font and thus renders it blank.
