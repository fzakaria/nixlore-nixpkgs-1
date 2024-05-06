From: "peterldowns" <peterldowns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libdevil (affects ffmpeg-full)
Date: Mon, 06 May 2024 17:00:28 +0000
Message-ID: <309417.c2096504660@nixpkgs.nixlore.dev>
In-Reply-To: <309417@nixpkgs.nixlore.dev>
References: <309417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309417#issuecomment-2096504660
X-GitHub-Login: peterldowns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, seems to work with this overlay on `pkgs`:

```nix
      environment.systemPackages = with pkgs.extend(self: super: {
        libdevil = super.libdevil.overrideAttrs (oldAttrs: {
          NIX_CFLAGS_COMPILE = "-Wno-register";
        });
      }); [ 
        # ...
        ffmpeg-full
        # ...
        ];
```
