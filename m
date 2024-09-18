From: "emanueljg" <emanueljg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flutter app build error, Cmake PkgConfig::GTK and graphite2 include missing.
Date: Wed, 18 Sep 2024 18:44:20 +0000
Message-ID: <341147.c2359171650@nixpkgs.nixlore.dev>
In-Reply-To: <341147@nixpkgs.nixlore.dev>
References: <341147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341147#issuecomment-2359171650
X-GitHub-Login: emanueljg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same error and managed to solve it by adding `pkg-config` and `gtk3` to `buildInputs`, just as suggested above. As a bonus, I've finally compiled a list of all other packages needed to stop that "one-time nagging" mentioned above:

```nix
  buildInputs = [
    # emulator hwdecode
    vulkan-loader 
    libGL        

    # build shell hook
    pkg-config

    # needed to not crash
    gtk3

    # fixes nagging
    pcre2.dev
    util-linux.dev
    libselinux
    libsepol
    libthai
    libdatrie
    xorg.libXdmcp
    xorg.libXtst
    lerc.dev
    libxkbcommon
    libepoxy
  ];
```
This smells like a bug though, you shouldn't need to do all this.
