From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vid-stab: unstable-2022-05-30 -> 1.1.1-unstable-2024-06-15, and other enhancements
Date: Sun, 08 Sep 2024 02:45:12 +0000
Message-ID: <340300.c2336522422@nixpkgs.nixlore.dev>
In-Reply-To: <340300@nixpkgs.nixlore.dev>
References: <340300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340300#issuecomment-2336522422
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you provide a reproducer to easily verify that this is still working as expected?

Upstream has a [`tests`](https://github.com/georgmartius/vid.stab/tree/master/tests) dir, but I haven't figure out how to use it yet.

For a manual test, build ffmpeg with vid-stab (use ffmpeg-full, or ffmpeg with https://github.com/NixOS/nixpkgs/pull/340304 cherry-picked), run:

```
./result-bin/bin/ffmpeg -i input_shaky.mp4 -vf vidstabdetect -f null -
./result-bin/bin/ffmpeg -i input_skaky.mp4 -vf vidstabtransform,unsharp=5:5:0.8:3:3:0.4 out_stabilized.mp4
```

I've tested it on a MacBook Pro M1 2020, works fine after this vid-stab version bump.

>Speaking of which, do you know why upstream hasn't done a release in so many years?

I've checked https://github.com/georgmartius/vid.stab/compare/90c76aca2cb06c3ff6f7476a7cd6851b39436656...8dff7ad3c10ac663745f2263037f6e42b993519c, they're mostly clean-up and darwin improvements. Maybe not worth a new release for upstream?

For aarch64-darwin users, https://github.com/georgmartius/vid.stab/pull/126 should be interesting .

But in my test, I don't have the problem described in https://github.com/georgmartius/vid.stab/issues/124. I've got 48 fps in vidstabdetect, and 38 fps in vidstabtransform, both before and after this version bump.
 
> This doesn't need to go through staging btw.

I'll try to re-target to `NixOS:master` later.
