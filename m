From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] widevine-cdm: add aarch64 support
Date: Thu, 13 Feb 2025 10:17:00 +0000
Message-ID: <343393.c2656126880@nixpkgs.nixlore.dev>
In-Reply-To: <343393@nixpkgs.nixlore.dev>
References: <343393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343393#issuecomment-2656126880
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `Mozilla/5.0 (X11; CrOS aarch64 15236.80.0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/109.0.5414.125 Safari/537.36` is what I use on firefox on my m2 to watch Netflix, I haven't tested it on ungoogled-chromium but I guess it should work as well,

I've tried with the above useragent (verified with https://ip.wtf) but same result: `C7701-1003` (instead of `M7701-1003`)

> Spotify should work out-of-the box so it might be good to test that first/if other drm content works

I'm unable to test spotify as I have no sound or bluetooth on my Thinkpad T14s yet.

Visiting https://bitmovin.com/demos/drm in chromium:
```
v  video/mp4; codecs="avc1.42c00d"
-  video/mp4; codecs="ec-3"
v  video/webm; codecs="vorbis,vp8"
v  video/mp2t; codecs="avc1.42E01E,mp4a.40.2"
```
```
-  widevine
-  playready
-  primetime
-  fairplay
```

I've triple-checked `chrome://settings/content/protectedContent` has: `Sites can play protected content` set.

Does widevine on aarch64 work for you? If, which browser?

edit: ah firefox, my actual browser-of-choice. I've set `browser.eme.ui.enabled` to `true` (was `false`), and `media.gmp-widevinecdm.enabled` to `true` (did not exist) as per https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/firefox/common.nix#L143 but also in firefox no netflix: `F7701-1003`
