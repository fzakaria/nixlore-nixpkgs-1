From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud31Packages.apps.memories: package by hand to remove pre-compiled binaries; nextcloud31Packages.apps.recognize: more cleanup
Date: Fri, 14 Mar 2025 15:14:01 +0000
Message-ID: <388067.c2724999542@nixpkgs.nixlore.dev>
In-Reply-To: <388067@nixpkgs.nixlore.dev>
References: <388067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388067#issuecomment-2724999542
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried this in a vm but I get:
> 
> > ❗  exiftool failed test: binary path is empty (run occ maintenance:repair or use system perl).

We don't need this as exiftool from us always works.

> > ❗  ffmpeg preview binary not found. Thumbnail generation may not work for videos.


That should be handles by ```ln -s ${lib.getExe ffmpeg} bin-ext/ffmpeg```

> Hmm, does this app have enough CLI tooling around, so we could write a VM test for this?

You need sizeable amount of pictures (200 IIRC) before it really kicks in. So with just a handful it just sits there and does not much.

And not really

```
 ➜ nextcloud-occ | grep memories
 memories
  memories:index                         Index the metadata in files
  memories:migrate-google-takeout        Migrate JSON metadata from Google Takeout
  memories:places-setup                  Setup reverse geocoding
```
