From: "Ryoschin" <Ryoschin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Studio not working in Vinegar?
Date: Thu, 25 Jan 2024 23:09:54 +0000
Message-ID: <282315.c1911141822@nixpkgs.nixlore.dev>
In-Reply-To: <282315@nixpkgs.nixlore.dev>
References: <282315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282315#issuecomment-1911141822
X-GitHub-Login: Ryoschin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, thank you. I'm not quite sure how to override vinegar's wine though.. Here is what fellas who were nice enough to help me came up with:
```nix
(vinegar.overrideAttrs (self: {
  buildInputs =
    map (v: if v.pname != "wine-wow" then v else gamePkgs.wine-ge)
    self.buildInputs;
}))
```
And it does build. However, when I run `vinegar studio`, here's the bunch of nonsense I get:
```console
2024/01/26 00:03:31 vinegar.go:161: Logging to file: /home/xceptional/.cache/vinegar/logs/Studio-2024-01-26T00:03:31+01:00.log
panic: runtime error: index out of range [4] with length 3

goroutine 36 [running]:
gioui.org/text.(*Shaper).NextGlyph(0xc00016c580)
	gioui.org@v0.4.1/text/shaper.go:454 +0x72d
gioui.org/widget.Label.LayoutDetailed({0x0, 0x0, {0x0, 0x0}, 0x0, 0x0, 0x0}, {{{0x0, 0x0}, {0x16a, ...}}, ...}, ...)
	gioui.org@v0.4.1/widget/label.go:82 +0x75b
gioui.org/widget.Label.Layout(...)
	gioui.org@v0.4.1/widget/label.go:43
gioui.org/widget/material.LabelStyle.Layout({{{0xa33e29, 0x12}, 0x0, 0x0}, {0x77, 0x77, 0x77, 0xff}, {0x8f, 0xbc, ...}, ...}, ...)
	gioui.org@v0.4.1/widget/material/label.go:153 +0x7ae
github.com/vinegarhq/vinegar/splash.(*Splash).drawDesc(0x14a580?, {{{0x0, 0x0}, {0x16a, 0x60}}, {0x3f800000, 0x3f800000}, {0xb25be0, 0xc0001c66c8}, {0xc164d811101df7f5, ...}, ...})
	github.com/vinegarhq/vinegar/splash/widgets.go:54 +0x1db
github.com/vinegarhq/vinegar/splash.(*Splash).drawCompact.func1.1.1.1({{{0x0, 0x0}, {0x16a, 0x60}}, {0x3f800000, 0x3f800000}, {0xb25be0, 0xc0001c66c8}, {0xc164d811101df7f5, 0x42636eb5, ...}, ...})
	github.com/vinegarhq/vinegar/splash/styles.go:54 +0x38
gioui.org/layout.Flex.Layout({0x0?, 0x0?, 0x0?, 0x0?}, {{{0x0, 0x0}, {0x16a, 0x76}}, {0x3f800000, 0x3f800000}, ...}, ...)
	gioui.org@v0.4.1/layout/flex.go:99 +0x295
github.com/vinegarhq/vinegar/splash.(*Splash).drawCompact.func1.1.1({{{0x0, 0x0}, {0x16a, 0x76}}, {0x3f800000, 0x3f800000}, {0xb25be0, 0xc0001c66c8}, {0xc164d811101df7f5, 0x42636eb5, ...}, ...})
	github.com/vinegarhq/vinegar/splash/styles.go:50 +0x4f4
gioui.org/layout.Flex.Layout({0x0?, 0x0?, 0x0?, 0x0?}, {{{0x1a0, 0x0}, {0x1a0, 0x76}}, {0x3f800000, 0x3f800000}, ...}, ...)
	gioui.org@v0.4.1/layout/flex.go:99 +0x295
github.com/vinegarhq/vinegar/splash.(*Splash).drawCompact.func1.1({{{0x1a0, 0x0}, {0x1a0, 0x76}}, {0x3f800000, 0x3f800000}, {0xb25be0, 0xc0001c66c8}, {0xc164d811101df7f5, 0x42636eb5, ...}, ...})
	github.com/vinegarhq/vinegar/splash/styles.go:43 +0x37a
gioui.org/layout.Flex.Layout({0x20?, 0x3f?, 0x9a?, 0x0?}, {{{0x1a0, 0x76}, {0x1a0, 0x76}}, {0x3f800000, 0x3f800000}, ...}, ...)
	gioui.org@v0.4.1/layout/flex.go:99 +0x295
github.com/vinegarhq/vinegar/splash.(*Splash).drawCompact.func1({{{0x1a0, 0x76}, {0x1a0, 0x76}}, {0x3f800000, 0x3f800000}, {0xb25be0, 0xc0001c66c8}, {0xc164d811101df7f5, 0x42636eb5, ...}, ...})
	github.com/vinegarhq/vinegar/splash/styles.go:38 +0x274
gioui.org/layout.Inset.Layout({0x109bda0?, 0x0?, 0x0?, 0x0?}, {{{0x1a0, 0x76}, {0x1a0, 0x76}}, {0x3f800000, 0x3f800000}, ...}, ...)
	gioui.org@v0.4.1/layout/layout.go:169 +0x39b
github.com/vinegarhq/vinegar/splash.(*Splash).drawCompact(0xc000126310?, {{{0x1c0, 0x96}, {0x1c0, 0x96}}, {0x3f800000, 0x3f800000}, {0xb25be0, 0xc0001c66c8}, {0xc164d811101df7f5, ...}, ...})
	github.com/vinegarhq/vinegar/splash/styles.go:35 +0x72
github.com/vinegarhq/vinegar/splash.(*Splash).Run(0xc0001263f0)
	github.com/vinegarhq/vinegar/splash/splash.go:200 +0x555
main.(*Binary).Main.func1()
	github.com/vinegarhq/vinegar/cmd/vinegar/vinegar.go:197 +0x25
created by main.(*Binary).Main in goroutine 1
	github.com/vinegarhq/vinegar/cmd/vinegar/vinegar.go:196 +0x5e7
```
