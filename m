From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add "/run/opengl-driver" to jellyfin runtimeDeps
Date: Sun, 09 Jun 2024 11:47:00 +0000
Message-ID: <315415.c2156459819@nixpkgs.nixlore.dev>
In-Reply-To: <315415@nixpkgs.nixlore.dev>
References: <315415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315415#issuecomment-2156459819
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be possible to dispatch from `onevpl` to `intel-media-sdk`. As far as I can tell our oneVPL package searches the implementation in `/run/opengl-driver/lib`.

Could someone with an Intel iGPU from 10th gen or older try running `ffmpeg_6-full.override { withVpl = true; withMfx = false; }`? I don't have an older device running NixOS...

If it does not work (as I would expect) try adding `intel-media-sdk` to `hardware.opengl.extraPackages` and see if that fixes it.

This command should suffice as a test.

```console
$ ffmpeg -init_hw_device vaapi=va:,kernel_driver=i915,driver=iHD -init_hw_device qsv=qs@va -filter_hw_device qs
```
