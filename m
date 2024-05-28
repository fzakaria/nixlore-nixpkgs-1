From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add "/run/opengl-driver" to jellyfin runtimeDeps
Date: Tue, 28 May 2024 21:39:48 +0000
Message-ID: <315415.c2136154136@nixpkgs.nixlore.dev>
In-Reply-To: <315415@nixpkgs.nixlore.dev>
References: <315415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315415#issuecomment-2136154136
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @PJungkamp. Just to be clear,  what problem this is solving? I've been using VPL for QSV with jellyfin successfully for a while now, though I am overriding ffmpeg to use libvpl:

```
    ffmpeg_6 = prev.ffmpeg_6.overrideAttrs (old: rec {
      configureFlags =
        # Remove deprecated Intel Media SDK support
        (builtins.filter (e: e != "--enable-libmfx") old.configureFlags)
        # Add Intel VPL support
        ++ [ "--enable-libvpl" ];
      buildInputs = old.buildInputs ++ [
        # VPL dispatcher
        pkgs.libvpl
      ];
    });
```

Perhaps something worth considering; Intel Media SDK looks to be deprecated https://github.com/Intel-Media-SDK/MediaSDK
