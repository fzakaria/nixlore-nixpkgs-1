From: "TophC7" <TophC7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: amdgpu still broken on 20250621
Date: Wed, 25 Jun 2025 22:24:48 +0000
Message-ID: <419838.c3006412842@nixpkgs.nixlore.dev>
In-Reply-To: <419838@nixpkgs.nixlore.dev>
References: <419838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419838#issuecomment-3006412842
X-GitHub-Login: TophC7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It should apparently be fixed with https://gitlab.com/kernel-firmware/linux-firmware/-/commit/cbbce56d6dcc1ec8fb485dfb92c68cb9acd51410 according to https://gitlab.freedesktop.org/drm/amd/-/issues/4348
> > I will test it.
> 
> I can report that cbbce56 indeed works. Overlay:
> 
> ```
> (self: super: {
>   linux-firmware = super.linux-firmware.overrideAttrs (old: rec {
>     pname = "linux-firmware";
>     version = "20250625";
>     src = super.fetchFromGitLab {
>       owner = "kernel-firmware";
>       repo = "linux-firmware";
>       rev = "cbbce56d6dcc1ec8fb485dfb92c68cb9acd51410";
>       hash = "sha256-7XN2g4cnHLnICs/ynt8dCpTJbbBkbOdtRm3by/XrDps=";
>     };
>   });
> })
> ```

came here to report the same, working on latest commit from main

```
linux-firmware = prev.linux-firmware.overrideAttrs (old: rec {
      version = "20250625";
      src = prev.fetchFromGitLab {
        owner = "kernel-firmware";
        repo = "linux-firmware";
        rev = "b05fabcd6f2a16d50b5f86c389dde7a33f00bb81";
        hash = "sha256-AvSsyfKP57Uhb3qMrf6PpNHKbXhD9IvFT1kcz5J7khM=";
      };
    });
```

Edit: 9070xt and my issue was no display output
