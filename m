From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: fix locale fallback on non-nixos systems
Date: Thu, 13 Feb 2025 10:33:22 +0000
Message-ID: <347965.c2656167547@nixpkgs.nixlore.dev>
In-Reply-To: <347965@nixpkgs.nixlore.dev>
References: <347965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347965#issuecomment-2656167547
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm running into an issue with this change and ghc locale detection. I'm on ubuntu with glibc 2.39, and with this PR, ghc (and cowsay) fail to correctly identify the `C.UTF-8` locale.
> 
> Before this PR, cowsay would fail on `en_US.UTF-8`, but succeed with `C.UTF-8`. After this PR, it fails for both. I tried adding the glibcLocales and glibcLocalesUtf8 packages to the environment, but ghc still can't correctly identify `C.UTF-8`.
> 
> I'm happy to try and track things down further if you could use help.

This is a pretty interesting failure mode. It implies that you have `/usr/lib/locale/locale-archive` but with no locales in it. Glibc's locale-archive format has not changed since 2.27, and I doubt you're using a nixpkgs that is using a glibc older than than. 

This means that if you were to `apt install cowsay` you'd see the same behavior.

Your options are
 - NixOS Method - `export LOCALE_ARCHIVE=$(nix build --no-link --print-out-paths nixpkgs\#glibcLocales)/lib/locale/locale-archive`
   - LOCALE_ARCHIVE here is a patch in nixpkgs. It will only applied to executables using nixpkgs's glibc.
 - Ubuntu Method  - Generate or install the locales on your ubuntu system `apt install language-pack-en`  (https://help.ubuntu.com/community/Locale)
 - Hacky Method - Delete `/usr/lib/locale/locale-archive` since it has no content. This will make you fall back to nix glibc locale.
