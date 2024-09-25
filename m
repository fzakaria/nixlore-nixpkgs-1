From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kabeljau: replace inkscape with cairosvg for build issues
Date: Wed, 25 Sep 2024 20:09:12 +0000
Message-ID: <343629.c2375156634@nixpkgs.nixlore.dev>
In-Reply-To: <343629@nixpkgs.nixlore.dev>
References: <343629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343629#issuecomment-2375156634
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks for the feedback. I'll keep working on it.
> > A silly question: why not bundle the icons with the source? They can't be that big.
> 
> i feel kind of icky commiting things to source code than can be generated from the source code already, especially when it's binary data

Understandable. So there's no way I can find to get `cairosvg` to render the horizontal and vertical edges without some antialiasing to the transparent background. (I even tried altering the SVG by adding the [`shape-rendering` property](https://www.w3.org/TR/SVG11/painting.html#ShapeRenderingProperty) globally and that didn't change the outcome.

Here's the corrected diff in case you want to try it yourself:
```diff
-		inkscape -o {{build-path}}/usr/share/icons/hicolor/$icon_width"x"$icon_width/apps/{{name}}.png -C -w $icon_width -h $icon_width --export-png-color-mode=RGBA_8 icons/hicolor/32x32/{{name}}.svg
+		cairosvg -o {{build-path}}/usr/share/icons/hicolor/$icon_width"x"$icon_width/apps/{{name}}.png --output-width $icon_width --output-height $icon_width -W 32 -H 32 icons/hicolor/32x32/{{name}}.svg
```

I'm going to close this PR for now as there doesn't seem to be a way to render the icons correctly.
