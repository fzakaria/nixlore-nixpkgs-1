From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [WIP] noto-fonts: build from source
Date: Wed, 31 Jul 2024 18:10:53 +0000
Message-ID: <331341.c2261109748@nixpkgs.nixlore.dev>
In-Reply-To: <331341@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341#issuecomment-2261109748
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     1. I got the impression on Matrix recently that people kind of hate from‐source font builds because they tend to be really slow and don’t necessarily produce tangible benefits. I like them, though, because after all, fonts are software. lib.sourceTypes.fromSource for life.

A font can contain web-assembly so i would only but as much trust in a font as i put in any pre compiled binary.

 >     2. We had an issue recently where updating ICU caused some tests in an emoji font to fail because it was checking for the presence of glyphs in a new version of Unicode. That kind of thing is annoying, though I don’t know if it’ll apply here.

Currently this does not have any tests, but probably not because most of these have set number characters which does not really change.

>     3. [State of Text Rendering 2024](https://behdad.org/text2024/) implied that there’s industry work on a new all‐Rust end‐to‐end font toolchain to replace the current tangled mess of Python. Do you know if that’s going to happen soon enough to drastically change the packaging (and perhaps performance) here?

I sadly do not know the current state of the rust font tool-chain.

> Am I correct in thinking that this approach requires one package per font?

Yes

 > So we would have to write a script to parse notofonts/notofonts.github.io@main/fontrepos.json (or whatever the right file is), and generate a package set, like how we have Hackage embedded into Nixpkgs?

I was intending to create a package that symlinks all the noto packages into one and than check that against https://github.com/notofonts/notofonts.github.io/tree/main/fonts in the check phase to see if anything is missing.

> I agree with emilazy that this approach is likely to be slow and have no tangible benefits, but it is still the right approach, kudos for working on it. ;-)

Definitely slower than just downloading font, but better than trusting random binary's from the internet.
