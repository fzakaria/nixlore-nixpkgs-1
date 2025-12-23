From: "io12" <io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: speechd: newest version hardcodes /bin/bash for sd_generic/GenericExecuteSynth
Date: Tue, 23 Dec 2025 20:43:54 +0000
Message-ID: <409229.c3687918949@nixpkgs.nixlore.dev>
In-Reply-To: <409229@nixpkgs.nixlore.dev>
References: <409229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409229#issuecomment-3687918949
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream fix wasn't released yet. I was able to fix it in my config with this:

```nix
{
  nixpkgs.overlays = [
    (self: super: {
      speechd = super.speechd.overrideAttrs (o: {
        postPatch = o.postPatch or "" + ''
          substituteInPlace src/modules/generic.c \
            --replace /bin/bash ${super.runtimeShell}
        '';
      });
    })
  ];
}
```
