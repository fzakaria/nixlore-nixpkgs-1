From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Sat, 08 Jun 2024 16:04:39 +0000
Message-ID: <264621.c2156087768@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-2156087768
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, looks like [this](https://github.com/NixOS/nixpkgs/commit/ec34e3d7407c7a0f5054277941f6cb7cb41002a1#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L20995-L20997) commit changed `ffmpeg_6-full` to not override 

> This is the config I use while this PR is still [underway](https://nixpk.gs/pr-tracker.html?pr=264621). Mostly copied from [here](https://github.com/RyanGibb/nixos/blob/0dbb10a2e7deee8b76129c9f32c07ad7bfb555a5/hosts/elephant/default.nix#L73).

Changing overlay to:

```
  nixpkgs.config.packageOverrides = prev: {
    jellyfin-ffmpeg = prev.jellyfin-ffmpeg.overrideAttrs (_: {
      withVpl = true;
    });
  };
  ```
  
Fixes this. But with https://github.com/NixOS/nixpkgs/pull/315425 we can remove the overlay and use VA-API as a hardware transcoding method (e.g. in jellfin's settings), which will use oneVPL under the hood.
