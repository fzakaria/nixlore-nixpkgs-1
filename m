From: "justanotherariel" <justanotherariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] zotero{,-beta}: refactor & update
Date: Sun, 25 May 2025 09:09:17 +0000
Message-ID: <409474.c2907707940@nixpkgs.nixlore.dev>
In-Reply-To: <409474@nixpkgs.nixlore.dev>
References: <409474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409474#issuecomment-2907707940
X-GitHub-Login: justanotherariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be some sort of regression. 

I'm getting the following error ([Full logs](https://pastebin.com/SYcgP6af)):
```
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed[3] to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.769197) [GFX1-]: Failed[3] to load EGL library: FEATURE_FAILURE_EGL_LOAD_3
```

This error is not present when running the non-beta version. This could be a bug in upstream or a missing dependency in the nix derivation. I tried a few things (adding pkgs to the libPath), but nothing seemed to work.

I'm running Wayland (KDE) and have an AMD RX7900XTX graphics card for reference. Maybe someone else can reproduce the issue? ([GLX Info](https://pastebin.com/DJXCy86D))

I'm not sure if this is worth mentioning even, since this is the beta version...
