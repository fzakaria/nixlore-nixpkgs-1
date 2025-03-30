From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mpv-unwrapped
Date: Sun, 30 Mar 2025 23:24:15 +0000
Message-ID: <394643.c2764798718@nixpkgs.nixlore.dev>
In-Reply-To: <394643@nixpkgs.nixlore.dev>
References: <394643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394643#issuecomment-2764798718
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a temporary workaround, building with `-disable-bridging-pch` seems to work (see https://github.com/mpv-player/mpv/issues/15591#issuecomment-2764797522):
```nix
postPatch = ... + ''
  substituteInPlace osdep/mac/meson.build \
    --replace-fail "'-emit-objc-header', " \
                   "'-emit-objc-header', '-disable-bridging-pch', "
'';
```
