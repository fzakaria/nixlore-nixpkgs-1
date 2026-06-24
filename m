From: "StanAngeloff" <StanAngeloff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: viber: Unable to use camera
Date: Wed, 24 Jun 2026 10:44:54 +0000
Message-ID: <402911.c4788416342@nixpkgs.nixlore.dev>
In-Reply-To: <402911@nixpkgs.nixlore.dev>
References: <402911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402911#issuecomment-4788416342
X-GitHub-Login: StanAngeloff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Update Jun 2026:**

I locally fixed both camera **and** video playback. It is ffmpeg but with a twist: Viber 24.9.x.y bundles its **own** FFmpeg 4 (`libav*.so.58`), and those bundled libs are linked against codec `.so`names current nixpkgs no longer provides. With those unresolved the Qt6 Multimedia FFmpeg backend plugin can't `dlopen`, so I was getting `could not load multimedia backend "ffmpeg"` / `No QtMultimedia backends found`, breaking both camera and video playback.

Fix: put nixpkgs' **`ffmpeg_4`** (not `ffmpeg`, `ffmpeg_4` matches the bundled `.so.58` ABI) on `libPath` ahead of `opt/viber/lib`, so it shadows the broken bundled libs. The latest `ffmpeg` (7.x) is too new - wrong versions of libs.

My override is here https://github.com/StanAngeloff/nix-meridian/blob/62a9f744efe9f12c07d6284bab9b4200699d2866/home/apps/viber/package.nix#L8-L33
