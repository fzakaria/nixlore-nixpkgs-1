From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg always throws segmentation fault at conversion
Date: Fri, 01 Dec 2023 15:06:25 +0000
Message-ID: <271313.c1836274601@nixpkgs.nixlore.dev>
In-Reply-To: <271313@nixpkgs.nixlore.dev>
References: <271313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271313#issuecomment-1836274601
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amazing, thank you. In case it helps anyone who'd like a fix in the meantime, here's a drop-in alternative:

```nix
(pkgs.ffmpeg.override {
  x264 = pkgs.x264.overrideAttrs (old: {
    postPatch = old.postPatch
      + pkgs.lib.optionalString (pkgs.stdenv.isDarwin) ''
        substituteInPlace Makefile --replace '$(if $(STRIP), $(STRIP) -x $@)' '$(if $(STRIP), $(STRIP) -S $@)'
      '';
  });
})
```
