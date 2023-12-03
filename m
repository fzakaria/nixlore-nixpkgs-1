From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Don't depend on ffmpeg-full
Date: Sun, 03 Dec 2023 13:23:38 +0000
Message-ID: <271863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271863
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In the process of cleaning up ffmpeg and merging the ffmpeg and ffmpeg-full derivations, I have decided that uses inside Nixpkgs should use the regular `ffmpeg`; `ffmpeg-full` being reserved for advanced users to install themselves due to its significantly larger closure:

https://github.com/NixOS/nixpkgs/blob/e2c4c9eafd27af8e5c5e4706834368eda9235470/pkgs/development/libraries/ffmpeg/generic.nix#L7-L22

However, some packages depended and still depend on ffmpeg-full and I have not touched those. This is about to change. I've compiled a list of packages that I will rip ffmpeg-full out of:

* liquidsoap
* corrscope
* obs-studio
* vokoscreen
* ffcast
* escrotum
* audiobookshelf
* audiobookshelf
* jellyfin-ffmpeg
* ffmpegthumbnailer
* handbrake
* imagination
* haruna
* video-trimmer
* peek
* restream
* tone
* tonelib-gfx
* tonelib-jam
* tonelib-zoom
* tonelib-metal
* tonelib-noisereducer
* MIDIVisualizer
* arcanPackages

Of course, some usages of ffmpeg-full might have good reasons behind them that I'm not aware of.

If you've been pinged, you are a maintainer of one of these packages. Please reply why you need `ffmpeg-full` or, respectively, why regular `ffmepg` is not enough for your needs such that we can make it fit your needs.

We might also allow some exceptions for ffmpeg-full usage should you require an ffmpeg feature that comes with a huge closure size.

Please either shoot a reply with the reason or react with a rocket if your package doesn't actually require `ffmpeg-full`. (Or remove yourself from its maintainers if you no longer intend to maintain it.)

While you're at it, please also check whether your package requires ffmpeg's headed playback/capture support (i.e. xorg, wayland, SDL, pipewire) or whether the headless variant is enough. Except for these headed components, `ffmpeg-headless` should be the exact same.

Additionally, if your package is pinned to i.e. ffmpeg_4 or ffmpeg_5, please also check whether your package actually still requires the older ABI.

You have one month to reply. After that I'll remove `ffmpeg-full` usages; whether it breaks your package or not.

## Maintainer ping

@AndersonTorres @Anton-Latukha @austinbutler @cpcloud @dali99 @dan4ik605743 @deviant @doronbehar @ehmry @ericdallo @jagajaga @jb55 @jojosch @justinas @jvanbruegge @kashw2 @league @materusPL @MP2E @OPNA2608 @orivej @puffnfresh @rasendubi @sikmir @wmertens

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271863
