From: "universish" <universish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: I cannot run auth.appimage in NixOS. error while loading shared libraries: libepoxy.so.0
Date: Thu, 24 Oct 2024 01:26:25 +0000
Message-ID: <350383.c2434013768@nixpkgs.nixlore.dev>
In-Reply-To: <350383@nixpkgs.nixlore.dev>
References: <350383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350383#issuecomment-2434013768
X-GitHub-Login: universish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't that how it's supposed to be?:
```
  programs.appimage = {
    enable = true;
    binfmt = true;
    package = pkgs.appimage-run.override {
      extraPkgs = pkgs: [ pkgs.libepoxy ];
    };
  };
```
https://wiki.nixos.org/w/index.php?title=Appimage#Register_AppImage_files_as_a_binary_type_to_binfmt_misc
