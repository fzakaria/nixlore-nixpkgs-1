From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WebGL broken in firefox-bin 121.0.1
Date: Sun, 21 Jan 2024 07:00:34 +0000
Message-ID: <282112.c1902536047@nixpkgs.nixlore.dev>
In-Reply-To: <282112@nixpkgs.nixlore.dev>
References: <282112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282112#issuecomment-1902536047
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Progresses so far:

- Confirmed that WebGL don't works on 121.0.1 and works on 121.0.

- Got those errors on console:

  ```
  [ERROR webrender::device::gl] Failed to compile vertex shader: gpu_cache_update

  [GFX1-]: wr_window_new: Shader(Compilation("gpu_cache_update", ""))
  [GFX1-]: Failed to connect WebRenderBridgeChild. isParent=true
  [GFX1-]: Fallback WR to SW-WR
  ```

- When 8705f94982bc99c9cac8d729fb63f86deb0e59f2 is reverted (in other words, current `nixpkgs` tree with 121.0 binary), the error is still reproduced.  Thus the cause may be somewhere in `nixpkgs` rather than Firefox itself.

- Neither `git log pkgs/applications/networking/browsers/firefox-bin/` nor `pkgs/applications/networking/browsers/firefox/` shows suspective commits.

I will dig Mesa and other dependencies.
