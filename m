From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sunshine: Missing amd and intel gpu encoding deps
Date: Fri, 20 Sep 2024 16:18:41 +0000
Message-ID: <343169.c2364081687@nixpkgs.nixlore.dev>
In-Reply-To: <343169@nixpkgs.nixlore.dev>
References: <343169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343169#issuecomment-2364081687
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Redhawk18 your log looks like vaapi was found, so hardware encoding should be working? the bits below

```
Sep 20 11:23:00 Mythra sunshine[2717]: [2024:09:20:11:23:00]: Info: // Ignore any errors mentioned above, they are not relevant. //
Sep 20 11:23:00 Mythra sunshine[2717]: [2024:09:20:11:23:00]: Info:
Sep 20 11:23:00 Mythra sunshine[2717]: [2024:09:20:11:23:00]: Info: Found H.264 encoder: h264_vaapi [vaapi]
Sep 20 11:23:00 Mythra sunshine[2717]: [2024:09:20:11:23:00]: Info: Found HEVC encoder: hevc_vaapi [vaapi]
```

also FWIW we actually don't use stock ffmpeg anymore -- we use sunshine's vendored binaries and patch them with [this bit](https://github.com/NixOS/nixpkgs/blob/c04d5652cfa9742b1d519688f65d1bbccea9eb7e/pkgs/servers/sunshine/default.nix#L96) -- if you look, ffmpeg isn't even an input to the derivation.
