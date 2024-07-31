From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [WIP] noto-fonts: build from source
Date: Wed, 31 Jul 2024 17:39:06 +0000
Message-ID: <331341.c2261030212@nixpkgs.nixlore.dev>
In-Reply-To: <331341@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341#issuecomment-2261030212
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some scattered thoughts:

1. I got the impression on Matrix recently that people kind of hate from‐source font builds because they tend to be really slow and don’t necessarily produce tangible benefits. I like them, though, because after all, fonts are software. `lib.sourceTypes.fromSource` for life.

2. We had an issue recently where updating ICU caused some tests in an emoji font to fail because it was checking for the presence of glyphs in a new version of Unicode. That kind of thing is annoying, though I don’t know if it’ll apply here.

3. [State of Text Rendering 2024](https://behdad.org/text2024/) implied that there’s industry work on a new all‐Rust end‐to‐end font toolchain to replace the current tangled mess of Python. Do you know if that’s going to happen soon enough to drastically change the packaging (and perhaps performance) here?
