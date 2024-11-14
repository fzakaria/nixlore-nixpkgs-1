From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 packages do not handle webp or avif image formats
Date: Thu, 14 Nov 2024 19:49:36 +0000
Message-ID: <304523.c2477281751@nixpkgs.nixlore.dev>
In-Reply-To: <304523@nixpkgs.nixlore.dev>
References: <304523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304523#issuecomment-2477281751
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to reproduce the specific things mentioned in this thread, on unstable `24.11.20241105.4aa3656`:

* I can produce thumbnails for AVIF and HEIF/HEIC, but need `qtimageformats` for WEBP.
* I can use AVIF as wallpaper, but not WEBP, even with `qtimageformats`. It seems like they aren't considered "media files" by KDE, potentially upstream issue?
* I can save AVIF and WEBP images from Spectacle without issue.
* I can see Youtube thumbnails in the media player applet when playing on Chromium.

As far as I can tell, adding `qtimageformats` should allow for improved WEBP support, but aside from that it will have limited benefits according to the [wiki page](https://doc.qt.io/qt-6/qtimageformats-index.html). Formats like AVIF and HEIF are provided by `kimageformats` instead, which is already included in the environment when `plasma6` is enabled.

https://github.com/NixOS/nixpkgs/blob/4aa36568d413aca0ea84a1684d2d46f55dbabad7/nixos/modules/services/desktop-managers/plasma6.nix#L75

That said, I don't see a reason not to include `qtimageformats` as well.
