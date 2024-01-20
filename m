From: "Airradda" <Airradda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Accessibility: Enable Text-to-Speech by default
Date: Sat, 20 Jan 2024 01:10:16 +0000
Message-ID: <282189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282189
X-GitHub-Login: Airradda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following comments by @Scrumplex and @Infinidoge on #281834, I decided to do a little searching to see what other packages have, but may not have them enabled by default, text-to-speech options under varying names. What I have found so far are:  
- [Mumble](https://github.com/NixOS/nixpkgs/blob/706887e45c13dfe7dd29c6bceab40c2e797afe14/pkgs/applications/networking/mumble/default.nix#L14) has `speechdSupport` disabled
- [Dasher](https://github.com/NixOS/nixpkgs/blob/706887e45c13dfe7dd29c6bceab40c2e797afe14/pkgs/applications/accessibility/dasher/default.nix#L17) has `speechSupport` (Note: There is not a `d`) enabled
- [Blightmud](https://github.com/NixOS/nixpkgs/blob/8b925da7b95355a106b3181fecff3c47610af045/pkgs/games/blightmud/default.nix#L8C2-L8C18) has `withTTS` disabled
- [Okular](https://github.com/NixOS/nixpkgs/blob/8b925da7b95355a106b3181fecff3c47610af045/pkgs/applications/kde/okular.nix#L8) has `withSpeech` enabled
- [Arcan](https://github.com/NixOS/nixpkgs/blob/8b925da7b95355a106b3181fecff3c47610af045/pkgs/by-name/ar/arcan/package.nix#L49C3-L49C31) has `useEspeak ? !stdenv.isDarwin`
- [Mob](https://github.com/NixOS/nixpkgs/blob/8b925da7b95355a106b3181fecff3c47610af045/pkgs/applications/misc/mob/default.nix#L5) has `withSpeech ? !stdenv.isDarwin`
- [Local-AI](https://github.com/ck3d/nixpkgs/blob/5cd992bea02feb4de02bd84f6fd472fa854cc071/pkgs/by-name/lo/local-ai/package.nix#L45) has `with_tts`, disabled. (This is not necessarily a client service, but the point remains.)

Also following a comment by @pluiedev on #281258,
> IMO, TTS, as an accessibility feature, should be enabled by default so that people don't have to hunt it down to enable it (which is made much harder if you actually rely on TTS to navigate the system, for example). People looking to "debloat" things by removing optional dependencies required for some part of the app to function can disable it manually.

I believe two things should happen:
1. Unify the option names to something like `withTTS`, `enableTTS`, etc.
2. Either enable the options by default or have a global option to enable them like `nixpkgs.config.accessibility`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282189
