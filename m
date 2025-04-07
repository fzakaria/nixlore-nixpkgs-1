From: "GoldsteinE" <GoldsteinE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-color-emoji: TTF file is broken / incompatible with some apps
Date: Mon, 07 Apr 2025 11:16:37 +0000
Message-ID: <396793.c2782970104@nixpkgs.nixlore.dev>
In-Reply-To: <396793@nixpkgs.nixlore.dev>
References: <396793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396793#issuecomment-2782970104
X-GitHub-Login: GoldsteinE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I found a reliable way to repro it.

1. Make a directory. Put `index.html` file in there (pasted below).
2. Do `nix build nixpkgs#noto-fonts-color-emoji` or equivalent and copy the resulting file into the same directory as `noto-color-emoji-system.ttf`.
3. Download the Google Fonts version from https://fonts.google.com/noto/specimen/Noto+Color+Emoji and save it to the same directory as `noto-color-emoji-google.ttf`.
4. Start some kind of local HTTP server in that directory, e.g. `python -m http.server` and navigate to it in Firefox. I tested it with a clean profile to be sure that my settings aren’t affecting anything.
5. Open the JS console to see the errors.

We observe that:

![Image](https://github.com/user-attachments/assets/e6c298f6-060b-404e-aa7c-1c41ca964230)

1. The font shipped with Nixpkgs doesn’t render, while the Google Fonts version does.
2. Firefox rejects Nixpkgs version because “no supported glyph data table(s) present”.

I attached a ZIP archive with all the repro files for convenience:

[emoji-repro.zip](https://github.com/user-attachments/files/19631009/emoji-repro.zip)

but you should also be able to reproduce it using the steps above and the snippet below:

  `index.html`
```html
<!DOCTYPE html>
<html>
	<head>
		<meta charset="utf-8">
		<title></title>
<style>
@font-face {
	font-family: "Noto Color Emoji System";
	src: url("noto-color-emoji-system.ttf");
}
@font-face {
	font-family: "Noto Color Emoji Google";
	src: url("noto-color-emoji-google.ttf");
}
.system {
	font-family: "Noto Color Emoji System";
}
.google {
	font-family: "Noto Color Emoji Google";
}
span {
	border: 1px dashed red;
}
</style>
	</head>
	<body>
		<span class="system">&#x1f600;</span>
		<span class="google">&#x1f600;</span>
	</body>
</html>
 ```
